#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MBTILES_PATH = os.path.join(PROJECT_ROOT, 'assets', 'geofield_assets.mbtiles')

def main():
    conn = sqlite3.connect(MBTILES_PATH)
    cur = conn.cursor()
    cur.execute("SELECT tile_data FROM tiles WHERE zoom_level=15 LIMIT 5")
    rows = cur.fetchall()

    for idx, (data,) in enumerate(rows):
        if data[:2] == b'\x1f\x8b':
            data = gzip.decompress(data)

        # Simple string extraction to see properties present in the tile protobuf
        print(f"\n--- Tile {idx+1} ---")
        pos = 0
        strings = []
        # Find ASCII strings > 2 chars
        import re
        s = re.findall(b'[\x20-\x7e]{3,}', data)
        for st in s[:30]:
            print("  ", st.decode('utf-8', errors='ignore'))

if __name__ == '__main__':
    main()
