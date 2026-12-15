#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')
MBTILES_PATH = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')

def tile2deg(xtile, ytile, zoom):
    import math
    n = 2.0 ** zoom
    lon_deg = xtile / n * 360.0 - 180.0
    lat_rad = math.atan(math.sinh(math.pi * (1 - 2 * ytile / n)))
    lat_deg = math.degrees(lat_rad)
    return lat_deg, lon_deg

def inspect_mbtiles_postes_bbox():
    if not os.path.exists(MBTILES_PATH):
        print("geofield_assets.mbtiles não encontrado.")
        return

    conn = sqlite3.connect(MBTILES_PATH)
    cur = conn.cursor()

    # Get tiles containing 'postes'
    cur.execute("SELECT zoom_level, tile_column, tile_row, tile_data FROM tiles WHERE zoom_level = 15")
    rows = cur.fetchall()

    min_lat, max_lat = 90.0, -90.0
    min_lng, max_lng = 180.0, -180.0
    tile_count_with_postes = 0

    for zoom, x, y, data in rows:
        if data[:2] == b'\x1f\x8b':
            data = gzip.decompress(data)
        # Check if 'postes' string is in byte data
        if b'postes' in data:
            tile_count_with_postes += 1
            # TMS row to Google y
            google_y = (1 << zoom) - 1 - y
            lat1, lng1 = tile2deg(x, google_y, zoom)
            lat2, lng2 = tile2deg(x + 1, google_y + 1, zoom)

            min_lat = min(min_lat, min(lat1, lat2))
            max_lat = max(max_lat, max(lat1, lat2))
            min_lng = min(min_lng, min(lng1, lng2))
            max_lng = max(max_lng, max(lng1, lng2))

    conn.close()

    print(f"=== POSTES NO geofield_assets.mbtiles (Zoom 15) ===")
    print(f"  Tiles com postes: {tile_count_with_postes}")
    print(f"  BBOX Latitude : {min_lat:.5f} até {max_lat:.5f}")
    print(f"  BBOX Longitude: {min_lng:.5f} até {max_lng:.5f}")

def inspect_sqlite_postes_region():
    db_path = os.path.join(ASSETS_DIR, 'ps_nome_alim_categorizado_pr.db')
    if not os.path.exists(db_path):
        print("ps_nome_alim_categorizado_pr.db não encontrado.")
        return

    conn = sqlite3.connect(db_path)
    cur = conn.cursor()

    cur.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = [r[0] for r in cur.fetchall()]

    print(f"\n=== POSTES NO BANCO DE DADOS SQLITE (ps_nome_alim_categorizado_pr.db) ===")
    for t in tables:
        try:
            cur.execute(f"SELECT MIN(latitude), MAX(latitude), MIN(longitude), MAX(longitude), COUNT(*) FROM '{t}'")
            row = cur.fetchone()
            print(f"  Tabela '{t}': {row[4]:,} registros")
            print(f"    Lat: {row[0]} até {row[1]}")
            print(f"    Lng: {row[2]} até {row[3]}")

            cur.execute(f"PRAGMA table_info('{t}')")
            cols = [c[1] for c in cur.fetchall()]
            for c in cols:
                if 'regional' in c.lower() or 'municipio' in c.lower() or 'cidade' in c.lower() or 'local' in c.lower():
                    cur.execute(f"SELECT `{c}`, COUNT(*) FROM '{t}' GROUP BY `{c}` LIMIT 10")
                    print(f"    Valores na coluna '{c}': {cur.fetchall()}")
        except Exception as e:
            print(f"    Erro ao ler tabela '{t}': {e}")

    conn.close()

if __name__ == '__main__':
    inspect_mbtiles_postes_bbox()
    inspect_sqlite_postes_region()
