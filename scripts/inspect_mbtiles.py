#!/usr/bin/env python3
import os
import sqlite3
import json

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MBTILES_PATH = os.path.join(PROJECT_ROOT, 'assets', 'geofield_assets.mbtiles')

def inspect_mbtiles_layers():
    conn = sqlite3.connect(MBTILES_PATH)
    cur = conn.cursor()

    cur.execute("SELECT value FROM metadata WHERE name = 'json'")
    row = cur.fetchone()
    if row:
        meta_json = json.loads(row[0])
        print("=== LAYERS EM METADATA DE geofield_assets.mbtiles ===")
        for layer in meta_json.get('vector_layers', []):
            print(f"- Layer ID: '{layer.get('id')}', minzoom: {layer.get('minzoom')}, maxzoom: {layer.get('maxzoom')}")
            print(f"  Fields: {list(layer.get('fields', {}).keys())[:8]}")

    conn.close()

if __name__ == '__main__':
    inspect_mbtiles_layers()
