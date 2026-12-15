#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')

# Esquina de Av. Getúlio Vargas x Rua Rockefeller (Rebouças / Curitiba)
# Coordenadas aproximadas: Lat -25.446, Lng -49.263
# BBOX de busca em torno do cruzamento (+/- 0.005)
MIN_LAT = -25.452
MAX_LAT = -25.440
MIN_LNG = -49.270
MAX_LNG = -49.256

def deg2tile(lat, lon, zoom):
    import math
    lat_rad = math.radians(lat)
    n = 2.0 ** zoom
    xtile = int((lon + 180.0) / 360.0 * n)
    ytile = int((1.0 - math.asinh(math.tan(lat_rad)) / math.pi) / 2.0 * n)
    return (xtile, ytile)

def main():
    print("=== VERIFICAÇÃO NA ESQUINA GETÚLIO VARGAS x ROCKEFELLER ===")
    
    # 1. Verificar no banco SQLite (ps_nome_alim_categorizado_pr.db)
    sqlite_path = os.path.join(ASSETS_DIR, 'ps_nome_alim_categorizado_pr.db')
    if os.path.exists(sqlite_path):
        conn = sqlite3.connect(sqlite_path)
        cur = conn.cursor()
        cur.execute("""
            SELECT COUNT(*), MIN(latitude), MAX(latitude), MIN(longitude), MAX(longitude)
            FROM ps_nome_alim_categorizado_pr
            WHERE latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?
        """, (MIN_LAT, MAX_LAT, MIN_LNG, MAX_LNG))
        row = cur.fetchone()
        print(f"\n1. No SQLite (ps_nome_alim_categorizado_pr.db):")
        print(f"   Postes encontrados no cruzamento Getúlio Vargas x Rockefeller: {row[0]} postes!")
        conn.close()

    # 2. Verificar no MBTiles (geofield_assets.mbtiles)
    mbtiles_path = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')
    if os.path.exists(mbtiles_path):
        conn = sqlite3.connect(mbtiles_path)
        cur = conn.cursor()
        
        for zoom in [12, 13, 14, 15]:
            x, y = deg2tile(-25.446, -49.263, zoom)
            tms_y = (1 << zoom) - 1 - y
            cur.execute("SELECT tile_data FROM tiles WHERE zoom_level=? AND tile_column=? AND tile_row=?", (zoom, x, tms_y))
            r = cur.fetchone()
            if r:
                data = r[0]
                if data[:2] == b'\x1f\x8b':
                    data = gzip.decompress(data)
                has_postes = b'postes' in data
                print(f"\n2. No MBTiles (geofield_assets.mbtiles) Zoom {zoom}:")
                print(f"   Tile ({zoom}, {x}, {tms_y}) existe? SIM ({len(data)} bytes). Contém camada 'postes'? {has_postes}")
            else:
                print(f"\n2. No MBTiles Zoom {zoom}: Tile NÃO encontrado!")

        conn.close()

if __name__ == '__main__':
    main()
