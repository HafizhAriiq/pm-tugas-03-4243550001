# Tugas Rutin 3: Kalkulator IP Semester (Console)

## a. Identitas

| | |
|---|---|
| Nama | Hafizh Ariiq |
| NIM | 4243550001 |
| Program Studi | Ilmu Komputer, FMIPA, Universitas Negeri Medan |
| Mata Kuliah | Pemrograman Mobile (3KOM40215) |

## Cara Menjalankan

```
dart run
```

## b. Tangkapan Layar

Satu sesi program, termasuk input yang salah.

![Sesi program](hasil.png)

## c. Penjelasan Higher-Order Function dan Error Handling
Saya memakai fungsi higher-order pada beberapa fungsi di program ini. Seperti pada fungsi totalSks, fold digunakan untuk menambah semua SKS dari setiap mata kuliah. Pada fungsi hitungIp, fold digunakan untuk menambah hasil perkalian SKS dengan bobot, kemudian dibagi dengan total SKS. Pada fungsi perluDiperbaiki, dimana fungsi where di gunakan untuk menyaring mata kuliah yang bobotnya kurang dari dua, dan fungsi map mengambil nama mata kuliah tersebut. Pada fungsi cetakKhs, sort menerima fungsi pembanding sehingga daftar terurut dari nilai tertinggi ketika parameter urutkan bernilai true.

Untuk menangani error, saya memproses input yang tidak valid. Fungsi validasiSks melempar FormatException bila SKS tidak berada di antara satu dan enam. Fungsi bobot, yang memanggil validasiNilai, juga melempar FormatException bila nilai huruf tidak berkisar antara A hingga E. Saya menangkap kedua exception itu di fungsi main menggunakan blok on FormatException catch. Program menampilkan pesan, melewati data tersebut, lalu melanjutkan ke mata kuliah berikutnya tanpa berhenti.
## d. Pernyataan Penggunaan AI

Saya menggunakan Claude (AI) untuk membantu membuat kode program, kerangka README, dan panduan langkah git.
