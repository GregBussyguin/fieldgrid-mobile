#!/usr/bin/env python3
import os
import sqlite3
import json
import subprocess

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')
SCRATCH_DIR = os.path.join(PROJECT_ROOT, 'scratch')
os.makedirs(SCRATCH_DIR, exist_ok=True)

OUTPUT_MBTILES = os.path.join(ASSETS_DIR, 'geofield_assets.mbtiles')

def export_postes_geojsonl(out_file):
    db_path = os.path.join(ASSETS_DIR, 'ps_nome_alim_categorizado_pr.db')
    if not os.path.exists(db_path):
        return 0

    print(f"Exportando postes de {db_path}...")
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("SELECT id, cod, nome_alimentador, latitude, longitude FROM ps_nome_alim_categorizado_pr WHERE latitude IS NOT NULL AND longitude IS NOT NULL")
    
    count = 0
    with open(out_file, 'w', encoding='utf-8') as f:
        for r in cur:
            feat = {
                "type": "Feature",
                "geometry": {
                    "type": "Point",
                    "coordinates": [float(r[4]), float(r[3])]
                },
                "properties": {
                    "id": str(r[0]),
                    "cod": str(r[1]) if r[1] else "",
                    "nome_alimentador": str(r[2]) if r[2] else "",
                    "layer_type": "postes"
                }
            }
            f.write(json.dumps(feat) + '\n')
            count += 1
    conn.close()
    print(f"  -> Total de {count:,} postes exportados para {out_file}")
    return count

def export_chaves_geojsonl(out_file):
    db_path = os.path.join(ASSETS_DIR, 'chaves_pr_categorizado.db')
    if not os.path.exists(db_path):
        return 0

    print(f"Exportando chaves de {db_path}...")
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [t[0] for t in cur.fetchall()]

    count = 0
    with open(out_file, 'w', encoding='utf-8') as f:
        for table in tables:
            cur.execute(f"PRAGMA table_info('{table}')")
            cols = [c[1].lower() for c in cur.fetchall()]
            lat_col = 'latitude' if 'latitude' in cols else 'lat' if 'lat' in cols else None
            lng_col = 'longitude' if 'longitude' in cols else 'lng' if 'lng' in cols else None
            id_col = 'id' if 'id' in cols else cols[0]
            cod_col = 'cod' if 'cod' in cols else 'chave' if 'chave' in cols else None

            if lat_col and lng_col:
                query = f"SELECT `{id_col}`, `{cod_col if cod_col else id_col}`, `{lat_col}`, `{lng_col}` FROM '{table}' WHERE `{lat_col}` IS NOT NULL AND `{lng_col}` IS NOT NULL"
                cur.execute(query)
                for r in cur:
                    feat = {
                        "type": "Feature",
                        "geometry": {
                            "type": "Point",
                            "coordinates": [float(r[3]), float(r[2])]
                        },
                        "properties": {
                            "id": str(r[0]),
                            "cod": str(r[1]) if r[1] else "",
                            "layer_type": "chaves"
                        }
                    }
                    f.write(json.dumps(feat) + '\n')
                    count += 1
    conn.close()
    print(f"  -> Total de {count:,} chaves exportadas para {out_file}")
    return count

def export_transformadores_geojsonl(out_file):
    db_path = os.path.join(ASSETS_DIR, 'postos_pr_categorizado.db')
    if not os.path.exists(db_path):
        return 0

    print(f"Exportando transformadores de {db_path}...")
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [t[0] for t in cur.fetchall()]

    count = 0
    with open(out_file, 'w', encoding='utf-8') as f:
        for table in tables:
            cur.execute(f"PRAGMA table_info('{table}')")
            cols = [c[1].lower() for c in cur.fetchall()]
            lat_col = 'latitude' if 'latitude' in cols else 'lat' if 'lat' in cols else None
            lng_col = 'longitude' if 'longitude' in cols else 'lng' if 'lng' in cols else None
            id_col = 'id' if 'id' in cols else cols[0]

            if lat_col and lng_col:
                query = f"SELECT `{id_col}`, `{lat_col}`, `{lng_col}` FROM '{table}' WHERE `{lat_col}` IS NOT NULL AND `{lng_col}` IS NOT NULL"
                cur.execute(query)
                for r in cur:
                    feat = {
                        "type": "Feature",
                        "geometry": {
                            "type": "Point",
                            "coordinates": [float(r[2]), float(r[1])]
                        },
                        "properties": {
                            "id": str(r[0]),
                            "layer_type": "transformadores"
                        }
                    }
                    f.write(json.dumps(feat) + '\n')
                    count += 1
    conn.close()
    print(f"  -> Total de {count:,} transformadores exportados para {out_file}")
    return count

def export_subestacoes_geojsonl(out_file):
    db_path = os.path.join(ASSETS_DIR, 'subestacao_pr.db')
    if not os.path.exists(db_path):
        return 0

    print(f"Exportando subestações de {db_path}...")
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [t[0] for t in cur.fetchall()]

    count = 0
    with open(out_file, 'w', encoding='utf-8') as f:
        for table in tables:
            cur.execute(f"PRAGMA table_info('{table}')")
            cols = [c[1].lower() for c in cur.fetchall()]
            lat_col = 'latitude' if 'latitude' in cols else 'lat' if 'lat' in cols else None
            lng_col = 'longitude' if 'longitude' in cols else 'lng' if 'lng' in cols else None
            id_col = 'id' if 'id' in cols else cols[0]

            if lat_col and lng_col:
                query = f"SELECT `{id_col}`, `{lat_col}`, `{lng_col}` FROM '{table}' WHERE `{lat_col}` IS NOT NULL AND `{lng_col}` IS NOT NULL"
                cur.execute(query)
                for r in cur:
                    feat = {
                        "type": "Feature",
                        "geometry": {
                            "type": "Point",
                            "coordinates": [float(r[2]), float(r[1])]
                        },
                        "properties": {
                            "id": str(r[0]),
                            "layer_type": "subestacoes"
                        }
                    }
                    f.write(json.dumps(feat) + '\n')
                    count += 1
    conn.close()
    print(f"  -> Total de {count:,} subestações exportadas para {out_file}")
    return count

def run_tippecanoe(files_dict):
    cmd = [
        "/usr/local/bin/tippecanoe",
        "-o", OUTPUT_MBTILES,
        "--minimum-zoom=10",
        "--maximum-zoom=15",
        "--no-tile-compression",
        "--no-feature-limit",
        "--no-tile-size-limit",
        "-r1",
        "--force"
    ]
    for layer_name, file_path in files_dict.items():
        cmd.extend(["-L", f"{layer_name}:{file_path}"])

    print(f"\nExecutando tippecanoe...")
    print(" ".join(cmd))
    res = subprocess.run(cmd, capture_output=True, text=True)
    print("Tippecanoe STDOUT:", res.stdout)
    if res.stderr:
        print("Tippecanoe STDERR:", res.stderr)
    return res.returncode == 0

def update_metadata_maxzoom():
    conn = sqlite3.connect(OUTPUT_MBTILES)
    cur = conn.cursor()
    cur.execute("INSERT OR REPLACE INTO metadata (name, value) VALUES ('maxzoom', '15')")
    cur.execute("SELECT value FROM metadata WHERE name = 'json'")
    row = cur.fetchone()
    if row:
        meta_json = json.loads(row[0])
        if 'vector_layers' in meta_json:
            for vl in meta_json['vector_layers']:
                vl['maxzoom'] = 15
            cur.execute("INSERT OR REPLACE INTO metadata (name, value) VALUES ('json', ?)", (json.dumps(meta_json),))
    conn.commit()
    conn.close()

def main():
    postes_file = os.path.join(SCRATCH_DIR, 'postes.jsonl')
    chaves_file = os.path.join(SCRATCH_DIR, 'chaves.jsonl')
    transformadores_file = os.path.join(SCRATCH_DIR, 'transformadores.jsonl')
    subestacoes_file = os.path.join(SCRATCH_DIR, 'subestacoes.jsonl')

    export_postes_geojsonl(postes_file)
    export_chaves_geojsonl(chaves_file)
    export_transformadores_geojsonl(transformadores_file)
    export_subestacoes_geojsonl(subestacoes_file)

    files_dict = {
        "postes": postes_file,
        "chaves": chaves_file,
        "transformadores": transformadores_file,
        "subestacoes": subestacoes_file,
    }

    success = run_tippecanoe(files_dict)
    if success:
        update_metadata_maxzoom()
        size_mb = os.path.getsize(OUTPUT_MBTILES) / (1024 * 1024)
        print(f"\n✅ NOVO GEOPERFIL MBTILES RECONSTRUÍDO COM SUCESSO! ({size_mb:.2f} MB)")
    else:
        print("\n❌ Erro ao executar tippecanoe.")

if __name__ == '__main__':
    main()
