# LogiTrack - Aplikasi Monitoring Pengiriman (UTS Pemrograman IV)

Aplikasi ini dibuat sebagai pemenuhan **Asesmen Tengah Semester (UTS)** mata kuliah Pemrograman IV. Aplikasi ini dibangun menggunakan Framework Flutter dan mensimulasikan sistem pelacakan paket sederhana dengan fitur Login dan Dashboard dinamis.

## 📋 Fitur & Pengerjaan Soal

Aplikasi ini mencakup penyelesaian untuk Soal 1 hingga Soal 5 dengan rincian sebagai berikut:

1.  **Desain UI Item Pengiriman (Soal 1)**
    * Menggunakan widget `Card` dan `ListTile` untuk menampilkan informasi resi, penerima, dan status.
2.  **Manajemen Data / Model (Soal 2)**
    * Implementasi class `DeliveryTask` dengan `factory method` untuk parsing JSON.
3.  **Halaman Login & Validasi (Soal 3)**
    * Validasi password (tidak boleh kosong & minimal 6 karakter).
    * Fitur *toggle visibility* (sembunyikan/lihat) password.
4.  **Menampilkan Data Dinamis (Soal 4)**
    * Menggunakan `FutureBuilder` untuk menangani state: *loading*, *error*, dan *hasData*.
5.  **Integrasi Mock API (Soal 5)**
    * Simulasi pengambilan data asinkron (async) dengan delay 2 detik.

## 📂 Struktur Folder & Penjelasan File

Berikut adalah struktur folder dalam folder `lib/` beserta fungsinya:

```text
lib/
├── main.dart                  # Entry point aplikasi (Menjalankan LoginPage pertama kali).
├── models/
│   └── delivery_task.dart     # (Jawaban Soal 2) Model data untuk merepresentasikan objek Pengiriman dari JSON.
├── services/
│   └── api_service.dart       # (Jawaban Soal 5) Simulasi API untuk mengambil data dummy secara asinkron.
└── ui/
    ├── login_page.dart        # (Jawaban Soal 3) Halaman Login dengan validasi form dan obscure text.
    └── dashboard_page.dart    # (Jawaban Soal 1 & 4) Halaman utama yang menampilkan list pengiriman menggunakan FutureBuilder.