"""
MODUL PRAKTIKUM 15 — AKTIVITAS 1: SETUP & MIGRASI KE DBMS TUJUAN
Proyek       : Sistem Informasi SehatKu (SDG 3 Kelompok 4 - TRPL 1B)
DBMS Sumber  : MySQL (`sistem_sehatku.laporan_keluhan`)
DBMS Tujuan  : Amazon DynamoDB Local (Key-Value Store)
Tabel Tujuan : `laporan_keluhan_key` (Partition Key: `key` [String], Attr: `value` [String JSON])

Cara menjalankan:
    python target-db/01_setup_dan_migrasi_dynamodb.py
"""

import json
import os
import re
from datetime import date, datetime
from pathlib import Path

import boto3
import pymysql
from botocore.exceptions import EndpointConnectionError

MYSQL_CONFIG = {
    "host": os.getenv("MYSQL_HOST", "localhost"),
    "port": int(os.getenv("MYSQL_PORT", "3306")),
    "user": os.getenv("MYSQL_USER", "root"),
    "password": os.getenv("MYSQL_PASSWORD", ""),
    "database": os.getenv("MYSQL_DATABASE", "sistem_sehatku"),
    "cursorclass": pymysql.cursors.DictCursor,
}

DYNAMO_CONFIG = {
    "endpoint_url": os.getenv("DYNAMO_ENDPOINT", "http://localhost:8000"),
    "region_name": os.getenv("AWS_REGION", "us-east-1"),
    "aws_access_key_id": os.getenv("AWS_ACCESS_KEY_ID", "local"),
    "aws_secret_access_key": os.getenv("AWS_SECRET_ACCESS_KEY", "local"),
}

TABLE_NAME = os.getenv("DYNAMO_TABLE", "laporan_keluhan_key")
SQL_FALLBACK_PATH = Path(__file__).resolve().parent.parent / "mysql" / "02_seed_data_uji.sql"


def get_dynamodb():
    return boto3.resource("dynamodb", **DYNAMO_CONFIG)


def recreate_table(dynamodb):
    """Membuat ulang tabel Key-Value `laporan_keluhan_key` secara bersih."""
    existing_tables = [t.name for t in dynamodb.tables.all()]
    if TABLE_NAME in existing_tables:
        print(f"[INFO] Tabel '{TABLE_NAME}' sudah ada -> menghapus untuk reset bersih...")
        dynamodb.Table(TABLE_NAME).delete()
        dynamodb.Table(TABLE_NAME).wait_until_not_exists()

    table = dynamodb.create_table(
        TableName=TABLE_NAME,
        KeySchema=[
            {"AttributeName": "key", "KeyType": "HASH"},
        ],
        AttributeDefinitions=[
            {"AttributeName": "key", "AttributeType": "S"},
        ],
        BillingMode="PAY_PER_REQUEST",
    )
    table.wait_until_exists()
    print(f"[BERHASIL] Tabel '{TABLE_NAME}' dibuat (Partition Key: key [S]).")
    return table


def normalize_row(row):
    clean = {}
    for k, v in row.items():
        if isinstance(v, (datetime, date)):
            clean[k] = v.isoformat()
        elif k == "detail_fasilitas" and isinstance(v, str):
            try:
                clean[k] = json.loads(v)
            except json.JSONDecodeError:
                clean[k] = v
        else:
            clean[k] = v
    return clean


def fetch_from_mysql():
    conn = pymysql.connect(**MYSQL_CONFIG)
    try:
        with conn.cursor() as cursor:
            cursor.execute(
                """
                SELECT
                    id_laporan,
                    id_pengguna,
                    jenis_keluhan,
                    deskripsi,
                    detail_fasilitas,
                    lokasi,
                    waktu_kejadian,
                    tanggal_laporan,
                    status
                FROM laporan_keluhan
                ORDER BY id_laporan
                """
            )
            return [normalize_row(dict(r)) for r in cursor.fetchall()]
    finally:
        conn.close()


def fetch_from_sql_fallback(sql_path: Path):
    """Fallback membaca data `laporan_keluhan` dari `mysql/02_seed_data_uji.sql`."""
    sql_text = sql_path.read_text(encoding="utf-8")
    match = re.search(
        r"INSERT INTO `laporan_keluhan` \([^)]+\) VALUES\s*(.*?);",
        sql_text,
        re.DOTALL,
    )
    if not match:
        return []

    rows = []
    pattern = re.compile(
        r"\((\d+),\s*(\d+),\s*'((?:[^'\\]|\\.)*)',\s*'((?:[^'\\]|\\.)*)',\s*'((?:[^'\\]|\\.)*)',\s*'((?:[^'\\]|\\.)*)',\s*(NULL|'[^']*'),\s*'([^']*)',\s*'([^']*)'\)"
    )
    for m in pattern.finditer(match.group(1)):
        waktu = None if m.group(7) == "NULL" else m.group(7).strip("'")
        detail_raw = m.group(5).replace('\\"', '"').replace("\\'", "'")
        try:
            detail_obj = json.loads(detail_raw)
        except json.JSONDecodeError:
            detail_obj = detail_raw
        rows.append(
            {
                "id_laporan": int(m.group(1)),
                "id_pengguna": int(m.group(2)),
                "jenis_keluhan": m.group(3),
                "deskripsi": m.group(4),
                "detail_fasilitas": detail_obj,
                "lokasi": m.group(6),
                "waktu_kejadian": waktu,
                "tanggal_laporan": m.group(8).replace(" ", "T"),
                "status": m.group(9),
            }
        )
    return rows


def main():
    print("=" * 68)
    print("  MODUL 15 — SETUP & MIGRASI DATA KE AMAZON DYNAMODB LOCAL")
    print("=" * 68)
    print(f"Endpoint DynamoDB : {DYNAMO_CONFIG['endpoint_url']}")
    print(f"Tabel Tujuan      : {TABLE_NAME}\n")

    dynamodb = get_dynamodb()
    try:
        table = recreate_table(dynamodb)
    except EndpointConnectionError:
        print("[ERROR] Tidak dapat terhubung ke Amazon DynamoDB Local di http://localhost:8000.")
        print("        Pastikan layanan DynamoDB Local sudah berjalan terlebih dahulu.")
        return

    try:
        rows = fetch_from_mysql()
        sumber = f"MySQL ({MYSQL_CONFIG['database']}.laporan_keluhan)"
    except Exception as err:
        print(f"[INFO] Koneksi MySQL tidak tersedia ({err}).")
        print(f"[INFO] Menggunakan fallback file SQL: {SQL_FALLBACK_PATH}")
        rows = fetch_from_sql_fallback(SQL_FALLBACK_PATH)
        sumber = SQL_FALLBACK_PATH.name

    with table.batch_writer() as batch:
        for row in rows:
            item = {
                "key": f"laporan:{row['id_laporan']}",
                "value": json.dumps(row, ensure_ascii=False),
            }
            batch.put_item(Item=item)

    print(f"\n[BERHASIL] {len(rows)} item dimigrasikan dari {sumber} ke '{TABLE_NAME}'.\n")

    # Verifikasi hasil migrasi
    items = sorted(
        table.scan().get("Items", []),
        key=lambda x: int(x["key"].split(":")[1]) if ":" in x["key"] and x["key"].split(":")[1].isdigit() else 999999,
    )
    print(f"Ringkasan Isi Tabel '{TABLE_NAME}' (Total: {len(items)} item):")
    print("-" * 68)
    print(f"{'KEY':<14} | {'JENIS KELUHAN':<22} | {'STATUS':<10} | LOKASI")
    print("-" * 68)
    for it in items:
        val = json.loads(it["value"])
        print(
            f"{it['key']:<14} | {val.get('jenis_keluhan', '-'):<22} | "
            f"{val.get('status', '-'):<10} | {val.get('lokasi', '-')}"
        )
    print("-" * 68)


if __name__ == "__main__":
    main()
