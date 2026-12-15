#!/usr/bin/env python3
import os
import sqlite3
import json

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MBTILES_PATH = os.path.join(PROJECT_ROOT, 'assets', 'geofield_assets.mbtiles')

def fix_mbtiles_maxzoom():
    if not os.path.exists(MBTILES_PATH):
        print("geofield_assets.mbtiles não encontrado.")
        return

    conn = sqlite3.connect(MBTILES_PATH)
    cur = conn.cursor()

    # Check current maxzoom in metadata
    cur.execute("SELECT value FROM metadata WHERE name = 'maxzoom'")
    row = cur.fetchone()
    print(f"maxzoom atual na tabela metadata: {row[0] if row else 'NÃO DEFINIDO'}")

    # Check max zoom in tiles table
    cur.execute("SELECT MAX(zoom_level) FROM tiles")
    max_tile_zoom = cur.fetchone()[0]
    print(f"Nível de zoom máximo real na tabela 'tiles': {max_tile_zoom}")

    # Fix 'maxzoom' in metadata table
    cur.execute("INSERT OR REPLACE INTO metadata (name, value) VALUES ('maxzoom', ?)", (str(max_tile_zoom),))
    
    # Fix vector_layers inside 'json' in metadata table
    cur.execute("SELECT value FROM metadata WHERE name = 'json'")
    json_row = cur.fetchone()
    if json_row:
        meta_json = json.loads(json_row[0])
        if 'vector_layers' in meta_json:
            for vl in meta_json['vector_layers']:
                vl['maxzoom'] = max_tile_zoom
            updated_json_str = json.dumps(meta_json)
            cur.execute("INSERT OR REPLACE INTO metadata (name, value) VALUES ('json', ?)", (updated_json_str,))

    conn.commit()
    conn.close()
    print(f"✅ Metadata do MBTiles atualizado com sucesso para maxzoom = {max_tile_zoom}!")

if __name__ == '__main__':
    fix_mbtiles_maxzoom()
