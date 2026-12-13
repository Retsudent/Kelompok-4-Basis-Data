import json
import boto3
from botocore.exceptions import ClientError

TABLE_NAME = "laporan_keluhan_key"

dynamodb = boto3.resource(
    "dynamodb",
    endpoint_url="http://localhost:8000",
    region_name="us-east-1",
    aws_access_key_id="local",
    aws_secret_access_key="local"
)

table = dynamodb.Table(TABLE_NAME)


def buat_key(id_laporan):
    return f"laporan:{id_laporan}"


def baca_item(key):
    response = table.get_item(Key={"key": key})
    return response.get("Item")


def tampilkan_item(item):
    if not item:
        print("Data tidak ditemukan.")
        return

    print("\nData ditemukan:")
    print("Key:", item["key"])
    try:
        value = json.loads(item["value"])
        print("Value:")
        print(json.dumps(value, ensure_ascii=False, indent=4))
    except (json.JSONDecodeError, TypeError):
        print("Value:", item.get("value"))


def create_data():
    print("\n=== CREATE: TAMBAH LAPORAN ===")
    id_laporan = input("Masukkan ID laporan baru: ").strip()

    if not id_laporan:
        print("ID laporan tidak boleh kosong.")
        return

    key = buat_key(id_laporan)

    if baca_item(key):
        print(f"Data dengan key {key} sudah ada. Create dibatalkan agar tidak menimpa data.")
        return


    data = {
        "id_laporan": int(id_laporan) if id_laporan.isdigit() else id_laporan,
        "id_pengguna": input("ID pengguna: ").strip(),
        "jenis_keluhan": input("Jenis keluhan: ").strip(),
        "deskripsi": input("Deskripsi: ").strip(),
        "lokasi": input("Lokasi: ").strip(),
        "waktu_kejadian": input("Waktu kejadian: ").strip(),
        "tanggal_laporan": input("Tanggal laporan (YYYY-MM-DD): ").strip(),
        "status": input("Status: ").strip()
    }

    konfirmasi = input(
        f"\nTambahkan laporan baru dengan key {key} ke tabel asli? (y/n): "
    ).strip().lower()

    if konfirmasi != "y":
        print("Create dibatalkan.")
        return

    table.put_item(
        Item={
            "key": key,
            "value": json.dumps(data, ensure_ascii=False)
        },
        ConditionExpression="attribute_not_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"CREATE berhasil. Data tersimpan dengan key: {key}")


def read_data():
    print("\n=== READ: LIHAT LAPORAN ===")
    id_laporan = input("Masukkan ID laporan: ").strip()

    if not id_laporan:
        print("ID laporan tidak boleh kosong.")
        return

    item = baca_item(buat_key(id_laporan))
    tampilkan_item(item)


def update_data():
    print("\n=== UPDATE: UBAH LAPORAN ===")
    id_laporan = input("Masukkan ID laporan yang akan diubah: ").strip()

    if not id_laporan:
        print("ID laporan tidak boleh kosong.")
        return

    key = buat_key(id_laporan)
    item = baca_item(key)

    if not item:
        print(f"Data {key} tidak ditemukan. Update dibatalkan.")
        return

    try:
        data = json.loads(item["value"])
    except (json.JSONDecodeError, TypeError):
        print("Value bukan JSON valid. Update dibatalkan.")
        return

    tampilkan_item(item)
    print("\nKosongkan input jika nilai tidak ingin diubah.")
    fields = [
        ("id_pengguna", "ID pengguna"),
        ("jenis_keluhan", "Jenis keluhan"),
        ("deskripsi", "Deskripsi"),
        ("lokasi", "Lokasi"),
        ("waktu_kejadian", "Waktu kejadian"),
        ("tanggal_laporan", "Tanggal laporan"),
        ("status", "Status")
    ]

    for field, label in fields:
        nilai_baru = input(f"{label} [{data.get(field, '')}]: ").strip()
        if nilai_baru:
            data[field] = nilai_baru

    print("\nData setelah perubahan:")
    print(json.dumps(data, ensure_ascii=False, indent=4))

    konfirmasi = input(
        "\nSimpan perubahan ke data asli di DynamoDB? (y/n): "
    ).strip().lower()

    if konfirmasi != "y":
        print("Update dibatalkan.")
        return

    table.put_item(
        Item={
            "key": key,
            "value": json.dumps(data, ensure_ascii=False)
        },
        ConditionExpression="attribute_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"UPDATE berhasil untuk key: {key}")


def delete_data():
    print("\n=== DELETE: HAPUS LAPORAN ===")
    id_laporan = input("Masukkan ID laporan yang akan dihapus: ").strip()

    if not id_laporan:
        print("ID laporan tidak boleh kosong.")
        return

    key = buat_key(id_laporan)
    item = baca_item(key)

    if not item:
        print(f"Data {key} tidak ditemukan. Delete dibatalkan.")
        return

    tampilkan_item(item)

    print("\nPERINGATAN: apakah yakin ingin menghapus?.")
    konfirmasi = input(
        f"Ketik HAPUS {id_laporan} untuk menghapus item {key}: "
    ).strip()

    if konfirmasi != f"HAPUS {id_laporan}":
        print("Delete dibatalkan. Data tetap tersimpan.")
        return

    table.delete_item(
        Key={"key": key},
        ConditionExpression="attribute_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"DELETE berhasil. Item {key} telah dihapus dari DynamoDB.")


def menu():
    while True:
        print("\n====================================")
        print("   CRUD KEY-VALUE - SISTEM SEHATKU")
        print("====================================")
        print("1. Create - Tambah laporan")
        print("2. Read   - Lihat laporan")
        print("3. Update - Ubah laporan")
        print("4. Delete - Hapus laporan")
        print("0. Keluar")
        print("====================================")
        print("Catatan: operasi dilakukan pada data asli.")
        pilihan = input("Pilih menu: ").strip()

        try:
            if pilihan == "1":
                create_data()
            elif pilihan == "2":
                read_data()
            elif pilihan == "3":
                update_data()
            elif pilihan == "4":
                delete_data()
            elif pilihan == "0":
                print("Program CRUD selesai.")
                break
            else:
                print("Pilihan tidak valid.")
        except ClientError as error:
            print(
                "Operasi DynamoDB gagal:",
                error.response.get("Error", {}).get("Message", str(error))
            )
        except ValueError:
            print("ID laporan harus berupa angka atau teks yang valid.")
        except Exception as error:
            print("Terjadi kesalahan:", error)


if __name__ == "__main__":
    try:
        table.load()
        print(f"Berhasil terhubung ke tabel: {TABLE_NAME}")
        print("Mode: CRUD langsung pada data asli.")
        print("Format key: laporan:<id_laporan>")
        menu()
    except ClientError as error:
        print(
            "Tidak dapat mengakses DynamoDB:",
            error.response.get("Error", {}).get("Message", str(error))
        )
        print("Pastikan DynamoDB Local aktif dan tabel tujuan sudah dibuat.")
    except Exception as error:
        print("Gagal menjalankan program:", error)
