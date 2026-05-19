# Laporan Tugas UI/UX Flutter — Aplikasi Chat UI

<aside>
📝

Laporan tugas UI/UX Flutter — Aplikasi Chat UI (Pilihan A).

</aside>

## Identitas

* **Nama:** Muhammad Agus Yuliansyah
* **NIM:** 2455201110014
* **Pilihan:** A

---

## Deskripsi singkat

Pada tugas ini saya membuat tampilan aplikasi chat sederhana menggunakan Flutter.

Aplikasi memiliki beberapa halaman utama seperti:

1. **Home Page** — menampilkan daftar chat pengguna lengkap dengan pencarian dan filter chat.
2. **Chat Detail Page** — menampilkan detail percakapan/chat antar pengguna.
3. **Pembaruan Page** — menampilkan halaman pembaruan atau status pengguna.

Aplikasi dibuat menggunakan widget-widget dasar Flutter dengan tampilan modern dan responsif agar nyaman digunakan pada berbagai ukuran layar.

---

## Widget yang digunakan

* **Scaffold** — struktur utama halaman
* **AppBar** — header aplikasi
* **Column** — menyusun widget secara vertikal
* **Row** — menyusun widget secara horizontal
* **Container** — membungkus dan mengatur tampilan widget
* **Padding** — memberikan jarak antar widget
* **SizedBox** — memberi spasi kosong
* **Text** — menampilkan teks
* **Icon** — menampilkan ikon
* **IconButton** — tombol berbentuk ikon
* **Expanded** — mengatur ukuran widget agar fleksibel
* **ListView.separated** — menampilkan daftar chat
* **GestureDetector** — menangani interaksi tap dan long press
* **Navigator** — perpindahan antar halaman
* **MaterialPageRoute** — routing halaman
* **BottomNavigationBar** — navigasi menu bawah
* **TextEditingController** — mengelola input teks
* **setState** — memperbarui tampilan secara dinamis
* **MediaQuery** — membuat tampilan responsif
* **HapticFeedback** — memberikan efek getar saat interaksi

Selain widget bawaan Flutter, aplikasi ini juga menggunakan beberapa custom widget seperti:

* **SearchBarWidget**
* **FilterTabsWidget**
* **ChatTile**
* **BottomNavBar**
* **RefreshingToast**
* **MessageBubble**

---

## Screenshot

> Tempelkan screenshot pada bagian-bagian berikut.

### Home Page

![hasil_ui](screenshot/Screenshot%202026-05-19%20192452.png)

### Chat Detail Page

![chat_detail](screenshot/Screenshot%202026-05-19%20192524.png)

### Tampilan Tambahan

![tambahan](screenshot/Screenshot%202026-05-19%20192541.png)

---

## Wireframe

> Tempelkan wireframe pada bagian-bagian berikut.

### Wireframe 1

![wireframe1](wireframe/Screenshot%202026-05-19%20191601.png)

### Wireframe 2

![wireframe2](wireframe/Screenshot%202026-05-19%20191649.png)

### Wireframe 3

![wireframe3](wireframe/Screenshot%202026-05-19%20191716.png)

---

## Kesulitan yang ditemui

Kesulitan yang saya alami adalah saat mengatur struktur project agar tetap rapi karena aplikasi memiliki banyak halaman dan custom widget. Selain itu, saya juga mengalami kendala saat membuat layout responsif dan navigasi antar halaman.

### Solusi

Saya mengatasinya dengan:

* Memisahkan folder project menjadi `models`, `pages`, `widgets`, dan `utils` agar kode lebih terstruktur.
* Menggunakan widget seperti `Expanded`, `Padding`, `SizedBox`, dan `MediaQuery` agar tampilan tetap responsif.
* Menggunakan `Navigator` dan `MaterialPageRoute` untuk perpindahan antar halaman dengan lebih mudah.
