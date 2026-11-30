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
<img width="248" height="310" alt="Cuplikan layar 2026-11-30 102119" src="https://github.com/user-attachments/assets/e64f39b8-8db4-4164-a089-49a0f7ee7443" />
<img width="247" height="305" alt="Cuplikan layar 2026-11-30 102146" src="https://github.com/user-attachments/assets/0c15b395-2898-4adf-b8bc-f742d64844ac" />
<img width="245" height="305" alt="Cuplikan layar 2026-11-30 102220" src="https://github.com/user-attachments/assets/569eb409-7a10-4a5e-964f-aaebb60bc24c" />
<img width="249" height="300" alt="Cuplikan layar 2026-11-30 102203" src="https://github.com/user-attachments/assets/b4c535f4-5156-4b82-b636-9886b3f6c3a9" />

## Cara Menjalankan
```bash
git clone https://github.com/Novasf17/kopi-nusantara.git
cd kopi-nusantara
flutter pub get
flutter run -d chrome
```
