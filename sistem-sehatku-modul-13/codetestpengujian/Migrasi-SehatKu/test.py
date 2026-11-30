import boto3
from boto3.dynamodb.conditions import Key

dynamodb = boto3.resource(
    'dynamodb',
    endpoint_url='http://localhost:8000',
    region_name='us-east-1',
    aws_access_key_id='dummy',
    aws_secret_access_key='dummy'
)

table = dynamodb.Table('laporan_keluhan')

response = table.query(
    IndexName='status-index',
    KeyConditionExpression=Key('status').eq('diproses')
)

for item in response['Items']:
    print(item)