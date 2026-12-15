#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')

def main():
    mbtiles_path = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')
    conn = sqlite3.connect(mbtiles_path)
    cur = conn.cursor()

    cur.execute("SELECT zoom_level, tile_column, tile_row, tile_data FROM tiles WHERE zoom_level = 15")
    rows = cur.fetchall()

    print(f"Total tiles no Zoom 15 no MBTiles: {len(rows)}")

    tiles_with_postes = 0
    total_postes_in_mbtiles = 0

    # Let's count how many tiles actually contain features in layer 'postes'
    for zoom, x, y, data in rows:
        if data[:2] == b'\x1f\x8b':
            data = gzip.decompress(data)
        
        # Check if 'postes' layer exists and has features
        # Field tag for Layer name = 1 (string), features = 2
        # Let's use pure python protobuf parsing
        pos = 0
        end = len(data)
        while pos < end:
            # Varint tag
            res = 0
            shift = 0
            while True:
                b = data[pos]
                pos += 1
                res |= (b & 0x7f) << shift
                if not (b & 0x80):
                    break
                shift += 7
            field_num = res >> 3
            wire_type = res & 0x07

            if field_num == 3 and wire_type == 2: # Layer
                # Varint length
                l_res = 0
                l_shift = 0
                while True:
                    b = data[pos]
                    pos += 1
                    l_res |= (b & 0x7f) << l_shift
                    if not (b & 0x80):
                        break
                    l_shift += 7
                
                layer_data = data[pos:pos+l_res]
                pos += l_res

                # Check layer name inside layer_data
                l_pos = 0
                l_end = len(layer_data)
                l_name = ""
                f_count = 0
                while l_pos < l_end:
                    r = 0; s = 0
                    while True:
                        b = layer_data[l_pos]; l_pos += 1
                        r |= (b & 0x7f) << s
                        if not (b & 0x80): break
                        s += 7
                    fn = r >> 3; wt = r & 0x07
                    if fn == 1 and wt == 2: # name
                        lr = 0; ls = 0
                        while True:
                            b = layer_data[l_pos]; l_pos += 1
                            lr |= (b & 0x7f) << ls
                            if not (b & 0x80): break
                            ls += 7
                        l_name = layer_data[l_pos:l_pos+lr].decode('utf-8', errors='ignore')
                        l_pos += lr
                    elif fn == 2 and wt == 2: # feature
                        lr = 0; ls = 0
                        while True:
                            b = layer_data[l_pos]; l_pos += 1
                            lr |= (b & 0x7f) << ls
                            if not (b & 0x80): break
                            ls += 7
                        f_count += 1
                        l_pos += lr
                    elif wt == 0:
                        while True:
                            b = layer_data[l_pos]; l_pos += 1
                            if not (b & 0x80): break
                    elif wt == 2:
                        lr = 0; ls = 0
                        while True:
                            b = layer_data[l_pos]; l_pos += 1
                            lr |= (b & 0x7f) << ls
                            if not (b & 0x80): break
                            ls += 7
                        l_pos += lr
                    elif wt == 1: l_pos += 8
                    elif wt == 5: l_pos += 4
                    else: break

                if l_name == 'postes' and f_count > 0:
                    tiles_with_postes += 1
                    total_postes_in_mbtiles += f_count
            elif wire_type == 0:
                while True:
                    b = data[pos]; pos += 1
                    if not (b & 0x80): break
            elif wire_type == 2:
                l_res = 0; l_shift = 0
                while True:
                    b = data[pos]; pos += 1
                    l_res |= (b & 0x7f) << l_shift
                    if not (b & 0x80): break
                    l_shift += 7
                pos += l_res
            elif wire_type == 1: pos += 8
            elif wire_type == 5: pos += 4
            else: break

    print(f"Tiles contendo feições na camada 'postes' no Zoom 15: {tiles_with_postes} de {len(rows)} tiles")
    print(f"Total de feições na camada 'postes' no Zoom 15: {total_postes_in_mbtiles:,} feições")

    conn.close()

if __name__ == '__main__':
    main()
