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


def buat_key(id_uji):
    """Membuat key khusus data pengujian."""
    return f"uji:laporan:{id_uji}"


def tampilkan_data(item):
    """Menampilkan value JSON dengan format yang mudah dibaca."""
    if not item:
        print("Data tidak ditemukan.")
        return

    print("\nData ditemukan:")
    print("Key :", item["key"])

    try:
        value = json.loads(item["value"])
        print("Value:")
        print(json.dumps(value, ensure_ascii=False, indent=4))
    except (json.JSONDecodeError, TypeError):
        print("Value:", item.get("value"))


def tambah_data():
    print("\n=== TAMBAH DATA UJI ===")
    id_uji = input("Masukkan ID pengujian (contoh: 001): ").strip()

    if not id_uji:
        print("ID pengujian tidak boleh kosong.")
        return

    key = buat_key(id_uji)

    # Pastikan key uji belum digunakan.
    response = table.get_item(Key={"key": key})
    if "Item" in response:
        print("Key pengujian sudah ada. Gunakan ID lain atau pilih Update.")
        return

    data = {
        "id_pengujian": id_uji,
        "jenis_keluhan": input("Jenis keluhan: ").strip(),
        "deskripsi": input("Deskripsi: ").strip(),
        "lokasi": input("Lokasi: ").strip(),
        "status": input("Status: ").strip()
    }

    table.put_item(
        Item={
            "key": key,
            "value": json.dumps(data, ensure_ascii=False)
        },
        ConditionExpression="attribute_not_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"Berhasil menambahkan data uji dengan key: {key}")


def lihat_data():
    print("\n=== LIHAT DATA UJI ===")
    id_uji = input("Masukkan ID pengujian: ").strip()

    if not id_uji:
        print("ID pengujian tidak boleh kosong.")
        return

    key = buat_key(id_uji)
    response = table.get_item(Key={"key": key})
    tampilkan_data(response.get("Item"))


def update_data():
    print("\n=== UPDATE DATA UJI ===")
    id_uji = input("Masukkan ID pengujian yang akan diupdate: ").strip()

    if not id_uji:
        print("ID pengujian tidak boleh kosong.")
        return

    key = buat_key(id_uji)
    response = table.get_item(Key={"key": key})

    if "Item" not in response:
        print("Data uji tidak ditemukan. Tidak ada data yang diubah.")
        return

    try:
        data = json.loads(response["Item"]["value"])
    except (json.JSONDecodeError, TypeError):
        print("Value pada item bukan JSON yang valid. Update dibatalkan.")
        return

    print("\nKosongkan input jika ingin mempertahankan nilai lama.")
    for field, label in [
        ("jenis_keluhan", "Jenis keluhan"),
        ("deskripsi", "Deskripsi"),
        ("lokasi", "Lokasi"),
        ("status", "Status")
    ]:
        nilai_baru = input(f"{label} [{data.get(field, '')}]: ").strip()
        if nilai_baru:
            data[field] = nilai_baru

    table.put_item(
        Item={
            "key": key,
            "value": json.dumps(data, ensure_ascii=False)
        },
        ConditionExpression="attribute_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"Berhasil mengupdate data uji: {key}")
    tampilkan_data({
        "key": key,
        "value": json.dumps(data, ensure_ascii=False)
    })


def hapus_data():
    print("\n=== HAPUS DATA UJI ===")
    id_uji = input("Masukkan ID pengujian yang akan dihapus: ").strip()

    if not id_uji:
        print("ID pengujian tidak boleh kosong.")
        return

    key = buat_key(id_uji)
    response = table.get_item(Key={"key": key})

    if "Item" not in response:
        print("Data uji tidak ditemukan. Tidak ada data yang dihapus.")
        return

    tampilkan_data(response["Item"])
    konfirmasi = input("\nYakin ingin menghapus data uji ini? (y/n): ").strip().lower()

    if konfirmasi != "y":
        print("Penghapusan dibatalkan.")
        return

    table.delete_item(
        Key={"key": key},
        ConditionExpression="attribute_exists(#k)",
        ExpressionAttributeNames={"#k": "key"}
    )

    print(f"Berhasil menghapus data uji: {key}")


def lihat_semua_data_uji():
    """Menampilkan hanya item yang key-nya diawali 'uji:laporan:'."""
    print("\n=== DAFTAR SELURUH DATA UJI ===")
    response = table.scan(
        FilterExpression="begins_with(#k, :prefix)",
        ExpressionAttributeNames={"#k": "key"},
        ExpressionAttributeValues={":prefix": "uji:laporan:"}
    )

    items = response.get("Items", [])

    while "LastEvaluatedKey" in response:
        response = table.scan(
            FilterExpression="begins_with(#k, :prefix)",
            ExpressionAttributeNames={"#k": "key"},
            ExpressionAttributeValues={":prefix": "uji:laporan:"},
            ExclusiveStartKey=response["LastEvaluatedKey"]
        )
        items.extend(response.get("Items", []))

    if not items:
        print("Belum ada data pengujian.")
        return

    for item in sorted(items, key=lambda x: x["key"]):
        tampilkan_data(item)
        print("-" * 40)

    print(f"Total data uji: {len(items)}")


def menu():
    while True:
        print("\n====================================")
        print("   CRUD KEY-VALUE - DATA PENGUJIAN")
        print("====================================")
        print("1. Tambah data (Create)")
        print("2. Lihat data berdasarkan ID (Read)")
        print("3. Update data (Update)")
        print("4. Hapus data (Delete)")
        print("5. Lihat semua data pengujian")
        print("0. Keluar")
        print("====================================")

        pilihan = input("Pilih menu: ").strip()

        try:
            if pilihan == "1":
                tambah_data()
            elif pilihan == "2":
                lihat_data()
            elif pilihan == "3":
                update_data()
            elif pilihan == "4":
                hapus_data()
            elif pilihan == "5":
                lihat_semua_data_uji()
            elif pilihan == "0":
                print("Program CRUD pengujian selesai.")
                break
            else:
                print("Pilihan tidak valid. Silakan pilih kembali.")
        except ClientError as error:
            print("Operasi DynamoDB gagal:", error.response.get("Error", {}).get("Message", str(error)))
        except Exception as error:
            print("Terjadi kesalahan:", error)


if __name__ == "__main__":
    try:
        # Memastikan tabel dapat diakses sebelum menu ditampilkan.
        table.load()
        print(f"Berhasil terhubung ke tabel DynamoDB: {TABLE_NAME}")
        print("Mode aman aktif: CRUD hanya menggunakan key 'uji:laporan:'.")
        menu()
    except ClientError as error:
        print("Tidak dapat mengakses DynamoDB:", error.response.get("Error", {}).get("Message", str(error)))
        print("Pastikan DynamoDB Local aktif dan tabel tujuan sudah dibuat.")
    except Exception as error:
        print("Gagal menjalankan program:", error)
