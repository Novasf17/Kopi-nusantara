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
| Tampilan Awal | Pencarian |
|---|---|
| ![Home](screenshots/1-home.png) | ![Search](screenshots/2-search.png) |

| Filter Kategori | Favorit |
|---|---|
| ![Kategori](screenshots/3-kategori.png) | ![Favorit](screenshots/4-favorit.png) |

## Video Demo


## Cara Menjalankan
```bash
git clone https://github.com/Novasf17/kopi-nusantara.git
cd kopi-nusantara
flutter pub get
flutter run -d chrome
```
