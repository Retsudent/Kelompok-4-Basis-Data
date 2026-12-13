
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


response = table.get_item(
    Key={
        'key': 'laporan:2'
    }
)

if 'Item' in response:
    data = json.loads(response['Item']['value'])

    print("Data laporan ditemukan:")
    print(json.dumps(data, indent=4, ensure_ascii=False))

else:
    print("Data laporan tidak ditemukan.")
