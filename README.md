# 📖 Al-Qur'an Digital

Aplikasi pembaca Al-Qur'an berbasis **Flutter** dan **Dart** yang mengambil data surat dan ayat langsung dari **eQuran.id API v2**.

Proyek ini dikerjakan untuk **UAS Praktikum Pemrograman Mobile J**, sebagai pengembangan lanjutan dari tugas UTS dengan tambahan halaman **Statistik Al-Qur'an**.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![Material Design 3](https://img.shields.io/badge/Material%20Design-3-009688)

---

## 👋 Hi, I'm Zentica!

Mahasiswa semester 5 S1 Teknik Informatika, UIN Maulana Malik Ibrahim Malang.

## ✨ Fitur

| Fitur | Keterangan |
| --- | --- |
| 📚 Daftar surat | Menampilkan 114 surat lengkap dengan nomor, nama latin, nama Arab, arti, jumlah ayat, dan tempat turun |
| 🔍 Pencarian | Cari surat berdasarkan nama latin, arti, atau nomor surat |
| 🕌 Filter tempat turun | Saring surat Mekah atau Madinah dengan `ChoiceChip` |
| 🧮 Ringkasan hasil | Jumlah surat dan total ayat mengikuti hasil pencarian dan filter |
| 📖 Detail surat | Seluruh ayat dengan teks Arab (RTL), teks latin, dan terjemahan bahasa Indonesia |
| 📝 Deskripsi surat | Informasi surat pada panel yang bisa dibuka dan ditutup |
| 👁️ Tampil/sembunyi teks latin | Tombol pada AppBar halaman detail |
| ⏳ Loading dan error handling | Indikator pemuatan, pesan kesalahan, dan tombol **Coba lagi** |
| 🔄 Pull-to-refresh | Tarik ke bawah untuk memuat ulang daftar surat |
| 📊 **Statistik Al-Qur'an** *(baru di UAS)* | Total surat, total ayat, rata-rata ayat per surat, perbandingan surat Mekah dan Madinah, serta 5 surat terpanjang dan terpendek |

## 🆕 Tambahan pada UAS

- Halaman baru `StatistikPage` yang didaftarkan sebagai route `/statistik`.
- Navigasi dari halaman Home lewat ikon grafik batang di AppBar, menggunakan `Navigator.pushNamed`.
- Halaman Statistik memakai endpoint `/surat` yang sudah ada, jadi tidak perlu package atau API baru.

## 🛠️ Teknologi

| Komponen | Keterangan |
| --- | --- |
| Framework | Flutter |
| Bahasa | Dart (SDK `^3.5.0`) |
| Desain | Material Design 3 (`colorSchemeSeed: Colors.teal`) |
| Package | [`http`](https://pub.dev/packages/http) |
| Sumber data | [eQuran.id API v2](https://equran.id/api/v2) |
| State | `StatefulWidget`, `setState`, dan `FutureBuilder` |

### Endpoint API

| Endpoint | Metode | Kegunaan |
| --- | --- | --- |
| `/surat` | GET | Daftar 114 surat (dipakai halaman Home dan Statistik) |
| `/surat/{nomor}` | GET | Detail satu surat beserta seluruh ayatnya (dipakai halaman Detail) |

## 🚀 Cara Menjalankan

Pastikan [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang.

```bash
# 1. Clone repositori
git clone https://github.com/zentikaputri2-pixel/UAS_Mobile.git
cd UAS_Mobile

# 2. Pasang dependensi
flutter pub get

# 3. Jalankan di emulator Android atau HP
flutter run
```

Untuk menjalankan di Chrome, tambahkan dukungan web satu kali saja:

```bash
flutter create . --platforms web
flutter run -d chrome
```

> Aplikasi membutuhkan koneksi internet karena data diambil dari API.

## 📂 Struktur Folder

```
lib/
├── main.dart                  # Titik masuk, tema, dan daftar route
├── models/
│   └── surat.dart             # Model Surat dan Ayat (fromJson)
├── services/
│   └── quran_service.dart     # Pengambilan data dari API
└── pages/
    ├── home_page.dart         # Daftar surat, pencarian, filter
    ├── detail_page.dart       # Detail surat dan daftar ayat
    └── statistik_page.dart    # Statistik Al-Qur'an (baru)
```

## 🧭 Alur Navigasi

```
HomePage ──(tap surat)──────────▶ DetailPage
    │
    └──(ikon grafik batang)─────▶ StatistikPage   (route: /statistik)
```

## 🔮 Saran Pengembangan

- Bookmark dan riwayat terakhir dibaca
- Audio murottal untuk setiap ayat atau surat
- Cache lokal agar bisa dibaca tanpa internet
- Mode gelap dan pengaturan ukuran huruf Arab
- Daftar surat pada halaman Statistik dapat ditekan untuk membuka detail
- State management yang lebih terstruktur (Provider atau Riverpod)

## 👩‍💻 Author

**Zentica Putri Destani**
S1 Teknik Informatika, UIN Maulana Malik Ibrahim Malang
GitHub: [@zentikaputri2-pixel](https://github.com/zentikaputri2-pixel)

## 🙏 Ucapan Terima Kasih
- [eQuran.id](https://equran.id) atas API Al-Qur'an yang terbuka untuk digunakan
