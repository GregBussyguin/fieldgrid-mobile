#!/usr/bin/env python3
import os
import sqlite3
import gzip

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MBTILES_PATH = os.path.join(PROJECT_ROOT, 'assets', 'geofield_assets.mbtiles')

def decode_varint(data, pos):
    res = 0
    shift = 0
    while True:
        b = data[pos]
        pos += 1
        res |= (b & 0x7f) << shift
        if not (b & 0x80):
            break
        shift += 7
    return res, pos

def parse_mvt_layer(data):
    # Returns (layer_name, feature_count)
    pos = 0
    end = len(data)
    name = "unknown"
    feature_count = 0

    while pos < end:
        tag_varint, pos = decode_varint(data, pos)
        field_num = tag_varint >> 3
        wire_type = tag_varint & 0x07

        if field_num == 1 and wire_type == 2: # name
            length, pos = decode_varint(data, pos)
            name = data[pos:pos+length].decode('utf-8', errors='ignore')
            pos += length
        elif field_num == 2 and wire_type == 2: # feature
            length, pos = decode_varint(data, pos)
            feature_count += 1
            pos += length
        elif wire_type == 0: # varint
            _, pos = decode_varint(data, pos)
        elif wire_type == 2: # length delimited
            length, pos = decode_varint(data, pos)
            pos += length
        elif wire_type == 1: # 64-bit
            pos += 8
        elif wire_type == 5: # 32-bit
            pos += 4
        else:
            break

    return name, feature_count

def parse_mvt_tile(data):
    # Field 3 in MVT tile is 'Layer' (wire_type = 2, tag = 0x1A)
    pos = 0
    end = len(data)
    layers = {}

    while pos < end:
        tag_varint, pos = decode_varint(data, pos)
        field_num = tag_varint >> 3
        wire_type = tag_varint & 0x07

        if field_num == 3 and wire_type == 2: # Layer
            length, pos = decode_varint(data, pos)
            layer_data = data[pos:pos+length]
            pos += length
            lname, count = parse_mvt_layer(layer_data)
            layers[lname] = layers.get(lname, 0) + count
        elif wire_type == 0:
            _, pos = decode_varint(data, pos)
        elif wire_type == 2:
            length, pos = decode_varint(data, pos)
            pos += length
        elif wire_type == 1:
            pos += 8
        elif wire_type == 5:
            pos += 4
        else:
            break

    return layers

def main():
    conn = sqlite3.connect(MBTILES_PATH)
    cur = conn.cursor()

    cur.execute("SELECT zoom_level, tile_data FROM tiles")
    rows = cur.fetchall()

    print(f"Total tiles em geofield_assets.mbtiles: {len(rows):,}")

    layer_counts_by_zoom = {}
    total_layer_counts = {}

    for zoom, data in rows:
        if data[:2] == b'\x1f\x8b':
            data = gzip.decompress(data)
        try:
            tile_layers = parse_mvt_tile(data)
            for layer_name, num_features in tile_layers.items():
                key = (zoom, layer_name)
                layer_counts_by_zoom[key] = layer_counts_by_zoom.get(key, 0) + num_features
                total_layer_counts[layer_name] = total_layer_counts.get(layer_name, 0) + num_features
        except Exception as e:
            print(f"Erro ao decodificar tile zoom {zoom}: {e}")

    print("\n================================================")
    print(" FEIÇÕES TOTAIS ARMAZENADAS NO MBTILES (SOMANDO TILES)")
    print("================================================")
    for layer, count in sorted(total_layer_counts.items()):
        print(f"  - Camada '{layer}': {count:,} feições no total")

    print("\n================================================")
    print(" CONTAGEM DE FEIÇÕES POR NÍVEL DE ZOOM")
    print("================================================")
    for (zoom, layer), count in sorted(layer_counts_by_zoom.items()):
        print(f"  Zoom {zoom:2d} | Camada '{layer:15s}': {count:,} feições")

    conn.close()

if __name__ == '__main__':
    main()
