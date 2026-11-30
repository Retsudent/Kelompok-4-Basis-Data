
import pymysql
import boto3
import json


mysql = pymysql.connect(
    host='localhost',
    user='root',
    password='',  
    database='sistem_sehatku',
    cursorclass=pymysql.cursors.DictCursor
)


dynamodb = boto3.resource(
    'dynamodb',
    endpoint_url='http://localhost:8000',
    region_name='us-east-1',
    aws_access_key_id='dummy',
    aws_secret_access_key='dummy'
)

table = dynamodb.Table('laporan_keluhan_key')


query = """
SELECT
    id_laporan,
    id_pengguna,
    jenis_keluhan,
    deskripsi,
    lokasi,
    waktu_kejadian,
    tanggal_laporan,
    status
FROM laporan_keluhan
ORDER BY id_laporan
"""

try:
    with mysql.cursor() as cursor:
        cursor.execute(query)
        data_laporan = cursor.fetchall()

    print("Jumlah data MySQL:", len(data_laporan))



    for laporan in data_laporan:

        key = f"laporan:{laporan['id_laporan']}"

        value = json.dumps(
            laporan,
            ensure_ascii=False,
            default=str
        )

        table.put_item(
            Item={
                'key': key,
                'value': value
            }
        )

        print("Berhasil migrasi:", key)

    print("\nMigrasi Key-Value berhasil!")

finally:
    mysql.close()
