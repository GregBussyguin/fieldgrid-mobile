#!/usr/bin/env python3
import os
import sqlite3

BACKUP_UC = os.path.expanduser('~/Desktop/geofield_assets_backup_regionais/uc_curitiba.db')

def main():
    if not os.path.exists(BACKUP_UC):
        print(f"Erro: {BACKUP_UC} não encontrado.")
        return

    conn = sqlite3.connect(BACKUP_UC)
    cur = conn.cursor()

    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'")
    tables = [r[0] for r in cur.fetchall()]

    print("==========================================")
    print(" INSPECIONANDO COLUNAS DE UC_CURITIBA (BACKUP)")
    print("==========================================")

    for table in tables:
        cur.execute(f"PRAGMA table_info('{table}')")
        cols = cur.fetchall()
        print(f"\nTabela: '{table}' ({len(cols)} colunas):")
        for c in cols:
            print(f"  - {c[1]} ({c[2]})")

        cur.execute(f"SELECT * FROM '{table}' LIMIT 1")
        row = cur.fetchone()
        if row:
            print("\nAmostra de dados:")
            for col_info, val in zip(cols, row):
                print(f"    {col_info[1]}: {val}")

    conn.close()

if __name__ == '__main__':
    main()
