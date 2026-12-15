#!/usr/bin/env python3
import os
import shutil
import sqlite3
import sys

# Define BBOX Estrito para o Município de Curitiba
MIN_LAT = -25.60
MAX_LAT = -25.33
MIN_LNG = -49.38
MAX_LNG = -49.15

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')
DESKTOP_BACKUP_DIR = os.path.expanduser('~/Desktop/geofield_assets_backup_regionais')

def deg2tile(lat, lon, zoom):
    import math
    lat_rad = math.radians(lat)
    n = 2.0 ** zoom
    xtile = int((lon + 180.0) / 360.0 * n)
    ytile = int((1.0 - math.asinh(math.tan(lat_rad)) / math.pi) / 2.0 * n)
    return (xtile, ytile)

def get_mbtiles_bounds(min_lat, max_lat, min_lng, max_lng, min_zoom=12, max_zoom=15):
    valid_tiles = set()
    for z in range(min_zoom, max_zoom + 1):
        x_min, y_max = deg2tile(max_lat, min_lng, z)
        x_max, y_min = deg2tile(min_lat, max_lng, z)
        
        for x in range(min(x_min, x_max), max(x_min, x_max) + 1):
            for y in range(min(y_min, y_max), max(y_min, y_max) + 1):
                tms_y = (1 << z) - 1 - y
                valid_tiles.add((z, x, tms_y))
    return valid_tiles

def process_sqlite_db(db_path):
    if not os.path.exists(db_path):
        return

    fname = os.path.basename(db_path)
    size_before = os.path.getsize(db_path) / (1024 * 1024)
    print(f"\n   Otimizando {fname} ({size_before:.1f} MB)...")

    conn = sqlite3.connect(db_path)
    cur = conn.cursor()

    # Remoção da camada 'outros_pontos' se existir
    if 'ps_nome_alim' in fname.lower():
        print("     -> Removendo completamente a tabela 'outros_pontos' conforme solicitado...")
        cur.execute("DROP TABLE IF EXISTS outros_pontos")

    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [r[0] for r in cur.fetchall()]

    for table in tables:
        cur.execute(f"PRAGMA table_info('{table}')")
        cols_info = cur.fetchall()
        cols = {c[1].lower(): c[1] for c in cols_info}

        # 1. Se for o banco de CHAVES: Manter APENAS 'Chaves Fusíveis'
        if 'chave' in fname.lower():
            type_col = None
            for c in cols_info:
                col_name = c[1]
                col_lower = col_name.lower()
                if any(k in col_lower for k in ['tipo', 'categoria', 'desc', 'espec', 'subtipo']):
                    type_col = col_name
                    break
            
            if type_col:
                cur.execute(f"""
                    DELETE FROM '{table}' 
                    WHERE UPPER(`{type_col}`) NOT LIKE '%FUSIVEL%' 
                      AND UPPER(`{type_col}`) NOT LIKE '%FUSÍVEL%'
                      AND UPPER(`{type_col}`) NOT LIKE '%FUS%'
                """)
                print(f"     -> Tabela '{table}': Mantidas APENAS Chaves Fusíveis (coluna '{type_col}')")

        # 2. Filtragem Geográfica por BBOX Estrito de Curitiba
        if 'latitude' in cols and 'longitude' in cols:
            lat_col, lng_col = cols['latitude'], cols['longitude']
            cur.execute(f"""
                DELETE FROM '{table}' 
                WHERE {lat_col} < ? OR {lat_col} > ? OR {lng_col} < ? OR {lng_col} > ?
            """, (MIN_LAT, MAX_LAT, MIN_LNG, MAX_LNG))
            print(f"     -> Tabela '{table}': registros fora da BBOX Curitiba removidos")

        elif 'lat' in cols and 'lng' in cols:
            lat_col, lng_col = cols['lat'], cols['lng']
            cur.execute(f"""
                DELETE FROM '{table}' 
                WHERE {lat_col} < ? OR {lat_col} > ? OR {lng_col} < ? OR {lng_col} > ?
            """, (MIN_LAT, MAX_LAT, MIN_LNG, MAX_LNG))
            print(f"     -> Tabela '{table}': registros fora da BBOX Curitiba removidos")

    conn.commit()
    print("     -> Executando VACUUM para compactar o arquivo em disco...")
    cur.execute("VACUUM")
    conn.close()

    size_after = os.path.getsize(db_path) / (1024 * 1024)
    print(f"   ✅ {fname}: {size_before:.1f} MB -> {size_after:.1f} MB (Economia: {size_before - size_after:.1f} MB)")

def process_mbtiles(mbtiles_path):
    if not os.path.exists(mbtiles_path):
        return

    fname = os.path.basename(mbtiles_path)
    size_before = os.path.getsize(mbtiles_path) / (1024 * 1024)
    print(f"\n3. Otimizando {fname} ({size_before:.1f} MB)...")

    print(f"   Calculando tiles dentro da BBOX Estrita de Curitiba (Zooms 12 a 15)...")
    valid_tiles = get_mbtiles_bounds(MIN_LAT, MAX_LAT, MIN_LNG, MAX_LNG, min_zoom=12, max_zoom=15)

    conn = sqlite3.connect(mbtiles_path)
    cur = conn.cursor()

    cur.execute("CREATE TEMP TABLE valid_bbox_tiles (zoom_level INTEGER, tile_column INTEGER, tile_row INTEGER, PRIMARY KEY (zoom_level, tile_column, tile_row))")
    cur.executemany("INSERT OR IGNORE INTO valid_bbox_tiles VALUES (?, ?, ?)", list(valid_tiles))

    cur.execute("SELECT name, type FROM sqlite_master WHERE name IN ('map', 'tiles')")
    objects = dict(cur.fetchall())

    if objects.get('map') == 'table':
        print("   Removendo tiles da tabela 'map' fora da BBOX e zooms > 15...")
        cur.execute("""
            DELETE FROM map 
            WHERE zoom_level > 15 
               OR NOT EXISTS (
                SELECT 1 FROM valid_bbox_tiles v 
                WHERE v.zoom_level = map.zoom_level 
                  AND v.tile_column = map.tile_column 
                  AND v.tile_row = map.tile_row
              )
        """)
        cur.execute("SELECT name FROM sqlite_master WHERE name='images' AND type='table'")
        if cur.fetchone():
            print("   Removendo imagens órfãs na tabela 'images'...")
            cur.execute("DELETE FROM images WHERE tile_id NOT IN (SELECT tile_id FROM map)")

    elif objects.get('tiles') == 'table':
        print("   Removendo tiles da tabela 'tiles' fora da BBOX e zooms > 15...")
        cur.execute("""
            DELETE FROM tiles 
            WHERE zoom_level > 15 
               OR NOT EXISTS (
                SELECT 1 FROM valid_bbox_tiles v 
                WHERE v.zoom_level = tiles.zoom_level 
                  AND v.tile_column = tiles.tile_column 
                  AND v.tile_row = tiles.tile_row
              )
        """)

    conn.commit()
    print("   Compactando MBTiles com VACUUM (aguarde alguns instantes)...")
    cur.execute("VACUUM")
    conn.close()

    size_after = os.path.getsize(mbtiles_path) / (1024 * 1024)
    print(f"   ✅ MBTiles reduzido: {size_before:.1f} MB -> {size_after:.1f} MB (Economia: {size_before - size_after:.1f} MB)")

def main():
    print("=" * 65)
    print("  GEOFIELD APP — OTIMIZAÇÃO DE ASSETS PARA < 100MB (CURITIBA)")
    print("=" * 65)

    if not os.path.exists(ASSETS_DIR):
        print(f"Erro: Diretório de assets não encontrado em {ASSETS_DIR}")
        sys.exit(1)

    # 1. Backup no Desktop
    print(f"\n1. Garantindo backup completo dos assets originais no Desktop...")
    os.makedirs(DESKTOP_BACKUP_DIR, exist_ok=True)
    
    asset_files = [f for f in os.listdir(ASSETS_DIR) if f.endswith('.db') or f.endswith('.mbtiles')]
    
    for fname in asset_files:
        src = os.path.join(ASSETS_DIR, fname)
        dst = os.path.join(DESKTOP_BACKUP_DIR, fname)
        if not os.path.exists(dst):
            print(f"   -> Salvando backup de {fname} ({os.path.getsize(src) / (1024*1024):.1f} MB) no Desktop...")
            shutil.copy2(src, dst)

    # 2. Filtrar bancos SQLite
    print(f"\n2. Filtrando e otimizando bancos SQLite (BBOX Curitiba: {MIN_LAT}, {MIN_LNG} -> {MAX_LAT}, {MAX_LNG})...")

    db_files = [f for f in asset_files if f.endswith('.db')]
    for db_file in db_files:
        process_sqlite_db(os.path.join(ASSETS_DIR, db_file))

    # 3. MBTiles
    mbtiles_path = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')
    process_mbtiles(mbtiles_path)

    # 4. Tamanho Final
    total_size = sum(os.path.getsize(os.path.join(ASSETS_DIR, f)) for f in os.listdir(ASSETS_DIR) if os.path.isfile(os.path.join(ASSETS_DIR, f))) / (1024 * 1024)

    print("\n" + "=" * 65)
    print(f"  ✅ REDUÇÃO CONCLUÍDA COM SUCESSO!")
    print(f"  📦 TAMANHO TOTAL DOS ASSETS EM DISCO: {total_size:.2f} MB")
    print(f"  📁 Backup completo mantido na Área de Trabalho:")
    print(f"     {DESKTOP_BACKUP_DIR}")
    print("=" * 65 + "\n")

if __name__ == '__main__':
    main()
