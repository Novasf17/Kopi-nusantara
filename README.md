#  Kopi Nusantara

Aplikasi mobile berbasis **Flutter** berupa daftar menu kedai kopi dalam satu halaman (single screen), dibuat untuk memenuhi tugas mata kuliah Pemrograman Mobile.

**Nama:** Neng Nova Siti Fathonah
**NIM:** 23552011455

## Deskripsi
Kopi Nusantara menampilkan menu kopi, non-kopi, dan makanan dalam bentuk kartu. Pengguna dapat mencari menu, memfilter berdasarkan kategori, menandai menu favorit, dan menambahkan menu ke pesanan. Seluruh data berasal dari data dummy.

## Fitur
-  Pencarian menu secara langsung
-  Filter kategori (Semua, Kopi, Non-Kopi, Makanan)
-  Tandai menu favorit dan filter menu favorit
-  Tombol tambah pesanan dengan notifikasi

## Widget Flutter yang Digunakan
- `Container`, `Row`, `Column`, `Stack`
- `Expanded`, `Flexible`
- `ListView` (kategori) dan `GridView` (daftar menu)
- `Image`, `Card/Container` bergaya kartu, `Text`

## Struktur Kode (Separation of Concerns)
lib/
├── main.dart # Titik masuk aplikasi + tema
├── models/ # Model data (MenuItem)
├── data/ # Data dummy
├── providers/ # State management (Provider)
├── widgets/ # Komponen UI (HeaderBanner, MenuCard, CategoryChips)
└── screens/ # Halaman utama (HomeScreen)

## State Management
Menggunakan **Provider** (`ChangeNotifier`) untuk mengelola pencarian, kategori, dan favorit.

## Screenshot
<img width="248" height="310" alt="Cuplikan layar 2026-11-30 102119" src="https://github.com/user-attachments/assets/0729f23e-3211-4c47-8b7c-4484dd8148a4" />
<img width="245" height="305" alt="Cuplikan layar 2026-11-30 102220" src="https://github.com/user-attachments/assets/42cbd398-3e41-4889-bb9c-9da4d616449e" />
<img width="249" height="300" alt="Cuplikan layar 2026-11-30 102203" src="https://github.com/user-attachments/assets/126fd958-796c-48b6-9876-9c92257da4fd" />
<img width="247" height="305" alt="Cuplikan layar 2026-11-30 102146" src="https://github.com/user-attachments/assets/b647a80f-9cd9-4ef3-a076-3d14bdc4cbc6" />
## Cara Menjalankan
```bash
git clone https://github.com/Novasf17/kopi-nusantara.git
cd kopi-nusantara
flutter pub get
flutter run -d chrome
```

## Link Demo
https://drive.google.com/file/d/1aOsx9lGIXLgCkf3hd5TPdrSYKB-FvEcg/view?usp=sharing 
