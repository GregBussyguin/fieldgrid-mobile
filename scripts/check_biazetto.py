#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')

# Rua José Izidoro Biazetto (Mossunguê / Ecoville, perto da BR-277)
# Lat ~ -25.438 a -25.448, Lng ~ -49.360 a -49.340
MIN_LAT = -25.450
MAX_LAT = -25.430
MIN_LNG = -49.365
MAX_LNG = -49.335

def deg2tile(lat, lon, zoom):
    import math
    lat_rad = math.radians(lat)
    n = 2.0 ** zoom
    xtile = int((lon + 180.0) / 360.0 * n)
    ytile = int((1.0 - math.asinh(math.tan(lat_rad)) / math.pi) / 2.0 * n)
    return (xtile, ytile)

def main():
    print("=== INVESTIGAÇÃO: RUA JOSÉ IZIDORO BIAZETTO (PERTO DA BR-277) ===")

    # 1. Buscar no SQLite (ps_nome_alim_categorizado_pr.db)
    sqlite_path = os.path.join(ASSETS_DIR, 'ps_nome_alim_categorizado_pr.db')
    if os.path.exists(sqlite_path):
        conn = sqlite3.connect(sqlite_path)
        cur = conn.cursor()
        
        # Buscar por nome de rua/alimentador ou por BBOX
        cur.execute("""
            SELECT id, cod, nome_alimentador, latitude, longitude
            FROM ps_nome_alim_categorizado_pr
            WHERE (latitude BETWEEN ? AND ?) AND (longitude BETWEEN ? AND ?)
            ORDER BY latitude, longitude
        """, (MIN_LAT, MAX_LAT, MIN_LNG, MAX_LNG))
        
        rows = cur.fetchall()
        print(f"\n1. No SQLite (ps_nome_alim_categorizado_pr.db):")
        print(f"   Total de postes encontrados na área de Biazetto / BR-277: {len(rows)} postes!")
        if rows:
            print(f"   Primeiros 5 postes:")
            for r in rows[:5]:
                print(f"     - ID: {r[0]}, Cod: {r[1]}, Alim: {r[2]}, Lat: {r[3]}, Lng: {r[4]}")

        # Também buscar especificamente se há registros com 'BIAZETTO' no alimentador ou tags
        cur.execute("""
            SELECT COUNT(*) FROM ps_nome_alim_categorizado_pr
            WHERE UPPER(nome_alimentador) LIKE '%BIAZETTO%' OR UPPER(tags_json) LIKE '%BIAZETTO%' OR UPPER(param_phone) LIKE '%BIAZETTO%'
        """)
        biazetto_named = cur.fetchone()[0]
        print(f"   Postes com menção explícita a 'BIAZETTO': {biazetto_named}")
        
        conn.close()

    # 2. Verificar no MBTiles (geofield_assets.mbtiles)
    mbtiles_path = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')
    if os.path.exists(mbtiles_path):
        conn = sqlite3.connect(mbtiles_path)
        cur = conn.cursor()

        print(f"\n2. No MBTiles (geofield_assets.mbtiles):")
        for zoom in [12, 13, 14, 15]:
            # Ponto central da Biazetto: -25.441, -49.351
            x, y = deg2tile(-25.441, -49.351, zoom)
            tms_y = (1 << zoom) - 1 - y
            cur.execute("SELECT tile_data FROM tiles WHERE zoom_level=? AND tile_column=? AND tile_row=?", (zoom, x, tms_y))
            r = cur.fetchone()
            if r:
                data = r[0]
                if data[:2] == b'\x1f\x8b':
                    data = gzip.decompress(data)
                has_postes = b'postes' in data
                
                # Decodificar se possivel
                postes_in_tile = 0
                try:
                    import mapbox_vector_tile
                    decoded = mapbox_vector_tile.decode(data)
                    if 'postes' in decoded:
                        postes_in_tile = len(decoded['postes']['features'])
                except Exception:
                    pass

                print(f"   Zoom {zoom} | Tile ({zoom}, {x}, {tms_y}): tamanho={len(data)} bytes, tem 'postes'={has_postes}, qtd_postes_no_tile={postes_in_tile}")
            else:
                print(f"   Zoom {zoom} | Tile ({zoom}, {x}, {tms_y}): NÃO EXISTE!")

        conn.close()

if __name__ == '__main__':
    main()
