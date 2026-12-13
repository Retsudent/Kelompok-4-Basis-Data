# Referensi Perintah CRUD Amazon DynamoDB Local (Python Boto3 & AWS CLI)

Tabel tujuan: **`laporan_keluhan_key`**  
Endpoint lokal: **`http://localhost:8000`**

---

## 1. `SELECT` (Membaca & Menyaring Data)

### Python (Boto3)
```python
# Membaca satu item berdasarkan Partition Key
resp = table.get_item(Key={"key": "laporan:4"})

# Menyaring item kategori 'Sanitasi Toilet'
scan_resp = table.scan(
    FilterExpression="contains(#val, :kategori)",
    ExpressionAttributeNames={"#val": "value"},
    ExpressionAttributeValues={":kategori": "Sanitasi Toilet"},
)
```

### AWS CLI (Alternatif)
```bash
aws dynamodb get-item \
  --table-name laporan_keluhan_key \
  --key '{"key": {"S": "laporan:4"}}' \
  --endpoint-url http://localhost:8000
```

---

## 2. `INSERT` (Menambahkan Data Baru)

### Python (Boto3)
```python
table.put_item(
    Item={
        "key": "laporan:99",
        "value": json.dumps(payload, ensure_ascii=False),
    }
)
```

### AWS CLI (Alternatif)
```bash
aws dynamodb put-item \
  --table-name laporan_keluhan_key \
  --item '{"key": {"S": "laporan:99"}, "value": {"S": "{\"id_laporan\":99,\"jenis_keluhan\":\"Sanitasi Toilet\",\"status\":\"menunggu\"}"}}' \
  --endpoint-url http://localhost:8000
```

---

## 3. `UPDATE` (Memperbarui Data yang Sudah Ada)

### Python (Boto3)
```python
table.update_item(
    Key={"key": "laporan:99"},
    UpdateExpression="SET #val = :new_val",
    ExpressionAttributeNames={"#val": "value"},
    ExpressionAttributeValues={":new_val": json.dumps(after_data, ensure_ascii=False)},
    ReturnValues="ALL_NEW",
)
```

### AWS CLI (Alternatif)
```bash
aws dynamodb update-item \
  --table-name laporan_keluhan_key \
  --key '{"key": {"S": "laporan:99"}}' \
  --update-expression "SET #val = :new_val" \
  --expression-attribute-names '{"#val": "value"}' \
  --expression-attribute-values '{":new_val": {"S": "{\"id_laporan\":99,\"jenis_keluhan\":\"Sanitasi Toilet\",\"status\":\"diproses\"}"}}' \
  --return-values ALL_NEW \
  --endpoint-url http://localhost:8000
```

---

## 4. `DELETE` (Menghapus Data Uji & Verifikasi)

### Python (Boto3)
```python
table.delete_item(Key={"key": "laporan:99"}, ReturnValues="ALL_OLD")
# Verifikasi penghapusan
verify = table.get_item(Key={"key": "laporan:99"}).get("Item")  # None
```

### AWS CLI (Alternatif)
```bash
aws dynamodb delete-item \
  --table-name laporan_keluhan_key \
  --key '{"key": {"S": "laporan:99"}}' \
  --endpoint-url http://localhost:8000

aws dynamodb get-item \
  --table-name laporan_keluhan_key \
  --key '{"key": {"S": "laporan:99"}}' \
  --endpoint-url http://localhost:8000
```
