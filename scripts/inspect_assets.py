#!/usr/bin/env python3
import os
import sqlite3

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')

def inspect_db(fname):
    path = os.path.join(ASSETS_DIR, fname)
    if not os.path.exists(path):
        print(f"Arquivo {fname} não encontrado.")
        return

    size_mb = os.path.getsize(path) / (1024 * 1024)
    print(f"\n==========================================")
    print(f" FILE: {fname} ({size_mb:.2f} MB)")
    print(f"==========================================")

    conn = sqlite3.connect(path)
    cur = conn.cursor()

    cur.execute("SELECT name, type FROM sqlite_master WHERE type IN ('table', 'view') AND name NOT LIKE 'sqlite_%'")
    items = cur.fetchall()

    for name, itype in items:
        if type == 'view':
            print(f" [VIEW] {name}")
            continue
        
        try:
            cur.execute(f"SELECT COUNT(*) FROM '{name}'")
            count = cur.fetchone()[0]
            print(f" [TABLE] '{name}': {count:,} registros")

            cur.execute(f"PRAGMA table_info('{name}')")
            cols = [c[1] for c in cur.fetchall()]
            print(f"         Colunas ({len(cols)}): {', '.join(cols[:10])}{'...' if len(cols)>10 else ''}")

            # Se for chaves, verificar tipos de chaves
            if 'chave' in fname.lower():
                for col in cols:
                    if 'tipo' in col.lower() or 'desc' in col.lower() or 'cat' in col.lower() or 'espec' in col.lower() or 'tipo_chave' in col.lower():
                        cur.execute(f"SELECT '{col}', `{col}`, COUNT(*) FROM '{name}' GROUP BY `{col}`")
                        print(f"         Categorias na coluna '{col}':")
                        for r in cur.fetchall():
                            print(f"           - {r[1]}: {r[2]:,} registros")

        except Exception as e:
            print(f" Erro ao ler tabela '{name}': {e}")

    conn.close()

def main():
    for f in os.listdir(ASSETS_DIR):
        if f.endswith('.db') or f.endswith('.mbtiles'):
            inspect_db(f)

if __name__ == '__main__':
    main()
