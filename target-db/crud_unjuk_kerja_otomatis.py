"""
MODUL PRAKTIKUM 15 — AKTIVITAS 2: UNJUK KERJA CRUD PADA DBMS TUJUAN
Proyek       : Sistem Informasi SehatKu (SDG 3 Kelompok 4 - TRPL 1B)
DBMS Tujuan  : Amazon DynamoDB Local (Key-Value Store)
Tabel Tujuan : `laporan_keluhan_key`

Operasi yang didemonstrasikan:
  1. SELECT -> GetItem (by key `laporan:4`) & Scan + Filter (`Sanitasi Toilet`)
  2. INSERT -> PutItem (`laporan:99`) + verifikasi GetItem
  3. UPDATE -> UpdateItem (`laporan:99`: status `menunggu` -> `diproses`) + verifikasi
  4. DELETE -> DeleteItem (`laporan:99`) + verifikasi GetItem (item tidak ditemukan)

Cara menjalankan:
  python target-db/02_crud_unjuk_kerja_dynamodb.py --step all
  python target-db/02_crud_unjuk_kerja_dynamodb.py --step select
  python target-db/02_crud_unjuk_kerja_dynamodb.py --step insert
  python target-db/02_crud_unjuk_kerja_dynamodb.py --step update
  python target-db/02_crud_unjuk_kerja_dynamodb.py --step delete
"""

import argparse
import json
import os
from datetime import datetime

import boto3
from botocore.exceptions import EndpointConnectionError

DYNAMO_CONFIG = {
    "endpoint_url": os.getenv("DYNAMO_ENDPOINT", "http://localhost:8000"),
    "region_name": os.getenv("AWS_REGION", "us-east-1"),
    "aws_access_key_id": os.getenv("AWS_ACCESS_KEY_ID", "local"),
    "aws_secret_access_key": os.getenv("AWS_SECRET_ACCESS_KEY", "local"),
}

TABLE_NAME = os.getenv("DYNAMO_TABLE", "laporan_keluhan_key")
TEST_KEY = "laporan:99"


def get_table():
    dynamodb = boto3.resource("dynamodb", **DYNAMO_CONFIG)
    return dynamodb.Table(TABLE_NAME)


def print_banner(title: str):
    print("\n" + "=" * 72)
    print(f"  {title}")
    print("=" * 72)


def demo_select(table):
    """Operasi SELECT pada DynamoDB Local: GetItem (by Partition Key) & Scan + Filter."""
    print_banner("1. OPERASI SELECT (READ) — GetItem & Scan Filter pada DynamoDB Local")

    # 1A. Key-based Lookup (GetItem) — workload utama Key-Value Store
    target_key = "laporan:4"
    print(f"[A] GetItem berdasarkan Partition Key: key = '{target_key}'")
    resp = table.get_item(Key={"key": target_key})
    item = resp.get("Item")
    if item:
        data = json.loads(item["value"])
        print("    Hasil GetItem:")
        print(json.dumps({"key": item["key"], "value": data}, indent=2, ensure_ascii=False))
    else:
        print(f"    [INFO] Item '{target_key}' tidak ditemukan. Jalankan 01_setup_dan_migrasi_dynamodb.py dahulu.")

    # 1B. Scan + Filter jenis_keluhan = 'Sanitasi Toilet'
    print("\n[B] Scan dengan FilterExpression (contains(value, 'Sanitasi Toilet')):")
    scan_resp = table.scan(
        FilterExpression="contains(#val, :kategori)",
        ExpressionAttributeNames={"#val": "value"},
        ExpressionAttributeValues={":kategori": "Sanitasi Toilet"},
    )
    filtered = scan_resp.get("Items", [])
    print(f"    Ditemukan {len(filtered)} laporan kategori 'Sanitasi Toilet':")
    for it in filtered:
        val = json.loads(it["value"])
        print(f"    - {it['key']:<11} | Status: {val.get('status'):<9} | Lokasi: {val.get('lokasi')}")


def demo_insert(table):
    """Operasi INSERT pada DynamoDB Local: PutItem data uji baru `laporan:99`."""
    print_banner(f"2. OPERASI INSERT (CREATE) — PutItem '{TEST_KEY}'")

    payload = {
        "id_laporan": 99,
        "id_pengguna": 3,
        "jenis_keluhan": "Sanitasi Toilet",
        "deskripsi": "Uji Modul 15: Kran wastafel toilet lantai 3 gedung kuliah bocor dan lantai licin",
        "detail_fasilitas": {
            "kategori_fasilitas": "Sanitasi & Toilet",
            "pasokan_air": "Mengalir Normal",
            "fasilitas_rusak": ["Kran wastafel bocor"],
            "tingkat_urgensi": "Sedang",
            "tindakan_dibutuhkan": "Penggantian karet seal kran wastafel",
        },
        "lokasi": "Gedung Kuliah Terpadu Lantai 3",
        "waktu_kejadian": "2026-12-13T09:15:00",
        "tanggal_laporan": datetime.now().strftime("%Y-%m-%dT%H:%M:%S"),
        "status": "menunggu",
    }

    resp = table.put_item(
        Item={
            "key": TEST_KEY,
            "value": json.dumps(payload, ensure_ascii=False),
        }
    )
    http_status = resp["ResponseMetadata"]["HTTPStatusCode"]
    print(f"[BERHASIL] PutItem '{TEST_KEY}' selesai (HTTPStatusCode: {http_status}).")

    # Verifikasi menggunakan GetItem
    verify = table.get_item(Key={"key": TEST_KEY}).get("Item")
    print("\nVerifikasi GetItem setelah INSERT:")
    print(json.dumps({"key": verify["key"], "value": json.loads(verify["value"])}, indent=2, ensure_ascii=False))


def demo_update(table):
    """Operasi UPDATE pada DynamoDB Local: UpdateItem mengubah status `laporan:99`."""
    print_banner(f"3. OPERASI UPDATE — UpdateItem '{TEST_KEY}' (menunggu -> diproses)")

    existing = table.get_item(Key={"key": TEST_KEY}).get("Item")
    if not existing:
        print(f"[INFO] Item '{TEST_KEY}' belum ada. Jalankan --step insert terlebih dahulu.")
        return

    before_data = json.loads(existing["value"])
    print(f"Kondisi SEBELUM UPDATE -> key: {TEST_KEY} | status: '{before_data.get('status')}'")

    after_data = dict(before_data)
    after_data["status"] = "diproses"
    after_data["catatan_update"] = "Diverifikasi admin; petugas kebersihan sedang menuju lokasi (Uji UPDATE Modul 15)"
    after_data["updated_at"] = datetime.now().strftime("%Y-%m-%dT%H:%M:%S")

    resp = table.update_item(
        Key={"key": TEST_KEY},
        UpdateExpression="SET #val = :new_val",
        ExpressionAttributeNames={"#val": "value"},
        ExpressionAttributeValues={":new_val": json.dumps(after_data, ensure_ascii=False)},
        ReturnValues="ALL_NEW",
    )
    updated_item = resp["Attributes"]
    updated_val = json.loads(updated_item["value"])
    print(f"Kondisi SESUDAH UPDATE -> key: {updated_item['key']} | status: '{updated_val.get('status')}'")
    print("\nDetail Item Sesudah UPDATE:")
    print(json.dumps({"key": updated_item["key"], "value": updated_val}, indent=2, ensure_ascii=False))


def demo_delete(table):
    """Operasi DELETE pada DynamoDB Local: DeleteItem `laporan:99` + verifikasi GetItem."""
    print_banner(f"4. OPERASI DELETE — DeleteItem '{TEST_KEY}' & Verifikasi GetItem")

    resp = table.delete_item(
        Key={"key": TEST_KEY},
        ReturnValues="ALL_OLD",
    )
    http_status = resp["ResponseMetadata"]["HTTPStatusCode"]
    deleted_old = resp.get("Attributes")

    if deleted_old:
        old_val = json.loads(deleted_old["value"])
        print(f"[BERHASIL] Item '{TEST_KEY}' (status terakhir: '{old_val.get('status')}') berhasil dihapus (HTTP {http_status}).")
    else:
        print(f"[INFO] DeleteItem dijalankan (HTTP {http_status}), namun '{TEST_KEY}' sebelumnya sudah tidak ada.")

    # Verifikasi menggunakan SELECT / GetItem
    verify_resp = table.get_item(Key={"key": TEST_KEY})
    item_after = verify_resp.get("Item")
    print(f"\nVerifikasi SELECT (GetItem '{TEST_KEY}') setelah DELETE:")
    if item_after is None:
        print(f"    Hasil: Item '{TEST_KEY}' TIDAK DITEMUKAN (None) -> Penghapusan terverifikasi!")
    else:
        print(f"    [PERINGATAN] Item masih ditemukan: {item_after}")


def main():
    parser = argparse.ArgumentParser(
        description="Demonstrasi Unjuk Kerja CRUD pada Amazon DynamoDB Local (Modul 15)"
    )
    parser.add_argument(
        "--step",
        choices=["all", "select", "insert", "update", "delete"],
        default="all",
        help="Pilih operasi CRUD yang akan dijalankan (default: all)",
    )
    args = parser.parse_args()

    table = get_table()
    try:
        if args.step in ("all", "select"):
            demo_select(table)
        if args.step in ("all", "insert"):
            demo_insert(table)
        if args.step in ("all", "update"):
            demo_update(table)
        if args.step in ("all", "delete"):
            demo_delete(table)
    except EndpointConnectionError:
        print("[ERROR] Gagal terhubung ke Amazon DynamoDB Local (http://localhost:8000).")
        print("        Jalankan DynamoDB Local terlebih dahulu sebelum menjalankan skrip ini.")


if __name__ == "__main__":
    main()
