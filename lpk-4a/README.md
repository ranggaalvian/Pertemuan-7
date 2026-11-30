# LKP 4A — RESTful API Sederhana dengan Express

Mata Kuliah: Pemrograman Berbasis Platform
Program Studi S1 Teknik Informatika — Universitas Muhammadiyah Cirebon

API CRUD sederhana untuk resource **items** dengan penyimpanan **in-memory** (array JavaScript).
Data akan kembali ke kondisi awal setiap server di-restart.

## Teknologi
- Node.js
- Express.js
- Nodemon (dev dependency)

## Cara Menjalankan
```bash
npm install
npm run dev     # mode development (nodemon)
# atau
npm start       # mode biasa
```
Server berjalan di `http://localhost:3000`.

## Struktur Data
```json
{ "id": 1, "nama": "Laptop", "harga": 8000000 }
```

## Ringkasan Endpoint

| Method | Endpoint         | Fungsi         | Status Sukses |
|--------|------------------|----------------|---------------|
| GET    | `/api/items`     | Ambil semua    | 200           |
| GET    | `/api/items/:id` | Ambil 1 data   | 200           |
| POST   | `/api/items`     | Tambah data    | 201           |
| PUT    | `/api/items/:id` | Update data    | 200           |
| DELETE | `/api/items/:id` | Hapus data     | 200           |

## Detail Endpoint

### 1. GET `/api/items`
Mengambil seluruh item.

**Response 200**
```json
{
  "sukses": true,
  "data": [
    { "id": 1, "nama": "Laptop", "harga": 8000000 },
    { "id": 2, "nama": "Mouse", "harga": 150000 }
  ]
}
```

### 2. GET `/api/items/:id`
Mengambil satu item berdasarkan `id`.

**Response 200**
```json
{ "sukses": true, "data": { "id": 1, "nama": "Laptop", "harga": 8000000 } }
```
**Response 404**
```json
{ "sukses": false, "pesan": "Item tidak ditemukan" }
```

### 3. POST `/api/items`
Menambah item baru.

**Header:** `Content-Type: application/json`

**Body**
```json
{ "nama": "Keyboard", "harga": 300000 }
```
**Response 201**
```json
{ "sukses": true, "data": { "id": 3, "nama": "Keyboard", "harga": 300000 } }
```
**Response 400** (jika `nama` atau `harga` tidak diisi)
```json
{ "sukses": false, "pesan": "nama dan harga wajib diisi" }
```

### 4. PUT `/api/items/:id`
Memperbarui item. Field yang dikirim saja yang diubah (`nama` dan/atau `harga`).

**Body**
```json
{ "harga": 7500000 }
```
**Response 200**
```json
{ "sukses": true, "data": { "id": 1, "nama": "Laptop", "harga": 7500000 } }
```
**Response 404**
```json
{ "sukses": false, "pesan": "Item tidak ditemukan" }
```

### 5. DELETE `/api/items/:id`
Menghapus item.

**Response 200**
```json
{ "sukses": true, "pesan": "Item berhasil dihapus" }
```
**Response 404**
```json
{ "sukses": false, "pesan": "Item tidak ditemukan" }
```

## Kode Status HTTP yang Digunakan

| Kode | Makna                         |
|------|-------------------------------|
| 200  | OK                            |
| 201  | Created (setelah POST)        |
| 400  | Bad Request (input tidak valid) |
| 404  | Not Found                     |

## Pengujian
Pengujian dilakukan dengan Postman (5 screenshot pada folder `screenshots/`):

1. `01-get-all.png`
2. `02-get-by-id.png`
3. `03-post.png`
4. `04-put.png`
5. `05-delete.png`

Alternatif cepat dengan curl: `./test.sh`

## Identitas
- Nama: _Rangga Alvian Putra Pratama_
- NIM: _240511031_
