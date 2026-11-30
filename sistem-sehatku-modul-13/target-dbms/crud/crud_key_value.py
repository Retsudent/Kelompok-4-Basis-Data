
import boto3
import json

dynamodb = boto3.resource(
    'dynamodb',
    endpoint_url='http://localhost:8000',
    region_name='us-east-1',
    aws_access_key_id='dummy',
    aws_secret_access_key='dummy'
)

table = dynamodb.Table('laporan_keluhan_key')


def create_data():
    data = {
        "id_laporan": 99,
        "id_pengguna": 3,
        "jenis_keluhan": "Pengujian CRUD",
        "deskripsi": "Data untuk pengujian Create",
        "lokasi": "Kampus",
        "status": "menunggu"
    }

    table.put_item(
        Item={
            'key': 'laporan:99',
            'value': json.dumps(data, ensure_ascii=False)
        }
    )

    print("CREATE: Data berhasil ditambahkan")

def read_data():
    response = table.get_item(
        Key={'key': 'laporan:99'}
    )

    if 'Item' in response:
        data = json.loads(response['Item']['value'])
        print("READ: Data ditemukan")
        print(json.dumps(data, indent=4, ensure_ascii=False))
    else:
        print("READ: Data tidak ditemukan")


def update_data():
    data = {
        "id_laporan": 99,
        "id_pengguna": 3,
        "jenis_keluhan": "Pengujian CRUD",
        "deskripsi": "Data berhasil diperbarui",
        "lokasi": "Gedung Rektorat",
        "status": "diproses"
    }

    table.update_item(
        Key={'key': 'laporan:99'},
        UpdateExpression='SET #v = :value',
        ExpressionAttributeNames={
            '#v': 'value'
        },
        ExpressionAttributeValues={
            ':value': json.dumps(data, ensure_ascii=False)
        }
    )

    print("UPDATE: Data berhasil diperbarui")


def delete_data():
    table.delete_item(
        Key={'key': 'laporan:99'}
    )

    print("DELETE: Data berhasil dihapus")



while True:
    print("\n=== MENU CRUD DYNAMODB ===")
    print("1. Create")
    print("2. Read")
    print("3. Update")
    print("4. Delete")
    print("5. Keluar")

    pilihan = input("Pilih menu: ")

    if pilihan == '1':
        create_data()
    elif pilihan == '2':
        read_data()
    elif pilihan == '3':
        update_data()
    elif pilihan == '4':
        delete_data()
    elif pilihan == '5':
        print("Program selesai")
        break
    else:
        print("Pilihan tidak valid")
