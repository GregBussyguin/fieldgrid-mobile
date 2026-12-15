#!/usr/bin/env python3
import os
import sqlite3

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS_DIR = os.path.join(PROJECT_ROOT, 'assets')
UC_DB = os.path.join(ASSETS_DIR, 'uc_curitiba.db')

def main():
    if not os.path.exists(UC_DB):
        print(f"Erro: {UC_DB} não encontrado.")
        return

    conn = sqlite3.connect(UC_DB)
    cur = conn.cursor()

    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [r[0] for r in cur.fetchall()]

    print("==========================================")
    print(" INSPECIONANDO UC_CURITIBA.DB")
    print("==========================================")

    for table in tables:
        cur.execute(f"SELECT COUNT(*) FROM '{table}'")
        count = cur.fetchone()[0]
        print(f"Tabela: {table} ({count:,} registros)")

        cur.execute(f"PRAGMA table_info('{table}')")
        cols = cur.fetchall()
        print("Colunas:")
        for c in cols:
            print(f" - {c[1]} ({c[2]})")

        # Amostra de 1 registro para ver o tamanho das colunas
        cur.execute(f"SELECT * FROM '{table}' LIMIT 1")
        row = cur.fetchone()
        if row:
            print("\nAmostra de 1 registro:")
            for col_info, val in zip(cols, row):
                val_str = str(val)
                length = len(val_str)
                print(f"   {col_info[1]}: {val_str[:50]}{'...' if length > 50 else ''} (Tamanho: {length} chars)")

        # Índices na tabela
        cur.execute(f"PRAGMA index_list('{table}')")
        indexes = cur.fetchall()
        print(f"\nÍndices na tabela ({len(indexes)}):")
        for idx in indexes:
            print(f" - {idx[1]} (Unique: {idx[2]})")

    conn.close()

if __name__ == '__main__':
    main()
