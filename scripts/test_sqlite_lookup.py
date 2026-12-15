#!/usr/bin/env python3
import os
import sqlite3

PROJECT_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def main():
    db_path = os.path.join(PROJECT_ROOT, 'assets', 'ps_nome_alim_categorizado_pr.db')
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = cur.fetchall()
    print("Tables in ps_nome_alim_categorizado_pr.db:", tables)

    for t in tables:
        tname = t[0]
        cur.execute(f"PRAGMA table_info({tname})")
        cols = [col[1] for col in cur.fetchall()]
        print(f"Table {tname} cols:", cols)
        cur.execute(f"SELECT * FROM {tname} LIMIT 1")
        print(f"Table {tname} row 1:", cur.fetchone())

if __name__ == '__main__':
    main()
