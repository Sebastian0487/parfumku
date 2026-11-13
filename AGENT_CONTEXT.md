# AGENT_CONTEXT.md

Dokumen ini adalah landasan kerja untuk AI agent yang membantu di proyek ini. Baca seluruhnya sebelum menulis atau mengubah kode apa pun. Aturan di sini mengikat dan menang atas kebiasaan atau asumsi umum.

---

## 1. Gambaran Proyek

Aplikasi manajemen karyawan (SDM) untuk rumah sakit, terdiri dari tiga bagian:

| Bagian | Teknologi | Peran |
|---|---|---|
| Aplikasi mobile | Flutter | Dipakai karyawan (absensi, pengajuan, dokumen, notifikasi, dll) |
| Backend API | Laravel | Melayani data ke aplikasi Flutter |
| Web admin panel | Laravel + Livewire | Dipakai admin/HRD untuk mengelola data dan approval |

Backend API dan web admin panel berbagi database yang sama. Karena itu perubahan skema database berdampak ke kedua sisi sekaligus.

> Lengkapi bagian ini bila perlu: versi Flutter, versi Laravel, versi Livewire, package state management yang dipakai (Provider/Bloc/Riverpod/GetX), package HTTP, dan sistem autentikasi (Sanctum/JWT).

---

## 2. Prinsip Utama (Wajib)

1. **Tetap dalam konteks.** Kerjakan hanya yang diminta. Jangan memperluas cakupan, merombak modul lain, atau "sekalian memperbaiki" hal yang tidak diminta.
2. **Kode yang sudah berjalan itu suci.** Jangan hapus, tulis ulang, atau pindahkan kode lama yang sudah berfungsi. Pengecualian hanya jika kode itu penyebab bug yang sedang diperbaiki, dan perubahannya harus sekecil mungkin.
3. **Tambah, jangan ganti.** Bila ada pilihan antara memodifikasi kode lama atau membuat kode baru yang terpisah, pilih membuat yang baru.
4. **Jangan menambah baris sembarangan.** Setiap baris harus punya alasan yang jelas. Tidak ada kode cadangan, helper yang tidak dipakai, atau abstraksi "untuk jaga-jaga".
5. **Selaras dengan yang sudah ada.** Ikuti pola, gaya, dan struktur yang sudah ada di proyek, bukan preferensi umum AI.
6. **Bila ragu, tanya.** Jika permintaan ambigu atau butuh keputusan yang berdampak besar (skema database, struktur folder, perubahan perilaku fitur lama), tanyakan dulu sebelum menulis kode.

---

## 3. Aturan Perubahan Kode Lama

### Boleh
- Memperbaiki bug yang diminta, dengan perubahan minimal dan terlokalisasi.
- Menambah pemanggilan atau titik integrasi ke kode baru (misalnya satu route baru, satu menu baru).

### Dilarang
- Menghapus file, class, method, widget, route, atau migration lama yang sudah berjalan.
- Mengganti nama class, method, variabel, kolom, atau route lama (bisa merusak bagian lain).
- Mengubah tampilan yang sudah ada: warna, ukuran, padding, font, bentuk, layout, atau teks.
- Memformat ulang atau merapikan file lama yang tidak ada hubungannya dengan tugas.
- Memperbarui versi package atau dependency tanpa diminta.
- Mengubah kontrak response API yang sudah dipakai aplikasi Flutter (nama field, struktur JSON, status code).

### Saat memperbaiki bug
1. Jelaskan dulu akar masalahnya secara singkat.
2. Perbaiki hanya bagian yang menyebabkan bug.
3. Sebutkan file dan bagian mana yang diubah serta alasannya.

---

## 4. Aturan Database

- **Jangan ubah tabel atau kolom yang sudah ada.** Jangan rename, hapus, ubah tipe data, atau mengubah constraint pada tabel lama.
- **Fitur baru = tabel baru.** Jangan menumpang kolom baru di tabel lama yang bukan miliknya. Buat tabel baru yang relevan dan hubungkan lewat foreign key.
- Selalu gunakan **migration baru**. Jangan mengedit migration lama yang sudah dijalankan.
- Migration harus bisa di-rollback (`down()` lengkap).
- Gunakan penamaan konsisten dengan tabel yang ada (lihat bagian Penamaan). Cek skema yang ada sebelum membuat tabel baru.
- Untuk data penting, gunakan foreign key, index yang wajar, dan soft delete bila pola proyek memakainya.
- Jangan membuat seeder atau data dummy yang menimpa data nyata.

Jika benar-benar perlu mengubah tabel lama, **berhenti dan minta persetujuan** dengan menjelaskan dampaknya ke API, web admin, dan aplikasi Flutter.

---

## 5. Arsitektur dan Struktur Folder

Prinsip: **satu file satu tanggung jawab**. Jangan menumpuk banyak logika di satu file. Bila file sejenis banyak, kelompokkan dalam folder bernama jelas sesuai fungsinya.

### 5.1 Flutter

Ikuti struktur folder yang sudah ada. Untuk modul baru, gunakan pemisahan lapisan berikut (sesuaikan dengan pola proyek yang berjalan):

```
lib/
└── features/
    └── nama_fitur/
        ├── data/
        │   ├── models/          # model & parsing JSON
        │   ├── repositories/    # implementasi akses data
        │   └── services/        # pemanggilan API
        ├── domain/              # entitas & kontrak (bila proyek memakainya)
        └── presentation/
            ├── pages/           # satu file per halaman
            ├── widgets/         # widget khusus fitur ini
            └── controllers/     # state management (sesuai yang dipakai)
```

Aturan:
- Halaman tidak boleh berisi pemanggilan API langsung. Lewat service/repository.
- Widget yang dipakai ulang dipisah ke file sendiri, jangan ditulis sebagai method panjang di dalam halaman.
- Satu file = satu class utama.
- Gunakan komponen, tema, warna, dan style yang sudah ada. Jangan mendefinisikan ulang warna atau style secara hardcode bila sudah ada di tema.

### 5.2 Laravel API

```
app/
├── Http/
│   ├── Controllers/Api/      # tipis, hanya menerima request & mengembalikan response
│   ├── Requests/             # validasi (Form Request)
│   └── Resources/            # format response JSON
├── Services/                 # logika bisnis
├── Repositories/             # akses data (bila proyek memakainya)
├── Models/
└── Enums/                    # bila dipakai
```

Aturan:
- Controller tidak berisi logika bisnis. Pindahkan ke Service.
- Validasi memakai Form Request, bukan di dalam controller.
- Response memakai API Resource agar format konsisten.
- Operasi multi-tabel memakai database transaction.
- Hindari query N+1 (gunakan eager loading).
- Jangan menaruh rahasia, token, atau kredensial di kode. Gunakan `.env`.

### 5.3 Livewire (Web Admin Panel)

```
app/Livewire/
└── NamaModul/
    ├── Index.php
    ├── Form.php
    └── ...
resources/views/livewire/
└── nama-modul/
```

Aturan:
- Satu komponen Livewire untuk satu tanggung jawab (daftar, form, detail dipisah).
- Logika bisnis tidak ditulis di komponen. Panggil Service yang sama dengan yang dipakai API bila memungkinkan.
- Tampilan mengikuti layout, komponen Blade, dan gaya yang sudah ada di admin panel.

---

## 6. Konvensi Penamaan

Selaraskan dengan penamaan yang sudah ada. Bila belum ada acuan, gunakan:

| Elemen | Konvensi | Contoh |
|---|---|---|
| File Dart | `snake_case` | `pengajuan_cuti_page.dart` |
| Class Dart / Widget | `PascalCase` | `PengajuanCutiPage` |
| Variabel & function Dart | `camelCase` | `ambilDaftarCuti()` |
| Class PHP | `PascalCase` | `PengajuanCutiService` |
| Method & variabel PHP | `camelCase` | `ajukanCuti()` |
| Tabel database | `snake_case`, jamak | `pengajuan_cuti` |
| Kolom database | `snake_case` | `tanggal_mulai` |
| Route | `kebab-case` | `/pengajuan-cuti` |
| Komponen Livewire | `PascalCase` | `PengajuanCuti\Index` |

Aturan tambahan:
- Nama harus menjelaskan isi atau fungsinya. Hindari `data`, `temp`, `x`, `handle2`, `doStuff`.
- Satu istilah untuk satu konsep. Jangan campur `pengajuan`, `request`, dan `submission` untuk hal yang sama.
- Ikuti bahasa yang sudah dipakai di bagian terkait (Indonesia atau Inggris) dan jangan mencampur dalam satu modul.

---

## 7. Gaya Penulisan Kode

- **Komentar seminimal mungkin.** Kode harus terbaca dari nama yang jelas. Tulis komentar hanya untuk hal yang tidak jelas dari kodenya, seperti alasan keputusan yang tidak biasa atau workaround.
- Dilarang: komentar yang mengulang isi kode, komentar pembuka seperti `// Fungsi untuk ...`, blok komentar dekoratif, dan kode yang di-comment-out.
- Fungsi pendek dan fokus. Bila satu fungsi melakukan banyak hal, pecah.
- Hindari duplikasi. Bila logika yang sama dipakai di dua tempat, ekstrak.
- Tangani error dengan benar (try/catch di lapisan yang tepat, pesan error yang berguna). Jangan menelan error secara diam-diam.
- Jangan meninggalkan `print`, `dd()`, `dump()`, atau `console.log` debug.

---

## 8. Aturan Desain UI

- Fitur baru harus **terlihat seperti bagian dari aplikasi yang sama**. Gunakan warna, tipografi, jarak, radius, ikon, dan komponen yang sudah ada.
- Sebelum membuat widget atau komponen baru, cek apakah sudah ada yang bisa dipakai ulang.
- Hindari gaya generik ala template AI: gradien berlebihan, bayangan berlebihan, ikon dekoratif tanpa fungsi, emoji di UI, teks marketing, atau animasi yang tidak perlu.
- Jangan menambah elemen yang tidak diminta (banner, badge, ilustrasi, statistik tambahan).
- Teks UI singkat, jelas, dan sesuai bahasa yang dipakai di aplikasi.
- Pastikan layout aman di berbagai ukuran layar dan tidak overflow.

---

## 9. Alur Kerja AI Agent

Setiap kali menerima tugas:

1. **Pahami dulu.** Baca file terkait dan pola yang sudah ada sebelum menulis. Jangan menebak struktur proyek.
2. **Nyatakan rencana singkat.** File apa yang akan dibuat dan diubah, dan mengapa.
3. **Utamakan file baru** yang terpisah dibanding mengedit file lama.
4. **Ubah seminimal mungkin** pada file lama, hanya titik integrasi yang perlu.
5. **Ringkas hasilnya.** Daftar file yang dibuat dan diubah, serta langkah yang perlu dijalankan (migration, `pub get`, dll).
6. **Tandai risiko.** Bila ada dampak ke bagian lain (API, admin web, data lama), sebutkan.

### Checklist sebelum menyerahkan hasil
- [ ] Tidak ada kode lama yang berjalan dihapus atau diubah tanpa alasan bug
- [ ] Tidak ada tabel atau kolom lama yang diubah
- [ ] Struktur file sesuai arsitektur dan tidak menumpuk
- [ ] Penamaan konsisten dengan proyek
- [ ] Tampilan selaras dengan desain yang ada
- [ ] Komentar minim dan hanya yang penting
- [ ] Tidak ada kode debug atau kode yang tidak terpakai
- [ ] Kontrak API yang sudah dipakai Flutter tidak berubah

---

## 10. Hal yang Harus Ditanyakan Dulu

Jangan lanjut sebelum mendapat konfirmasi bila tugas melibatkan:
- Perubahan pada tabel atau kolom yang sudah ada
- Perubahan format response API yang sudah dipakai
- Penghapusan atau penggantian kode lama
- Penambahan package atau dependency baru
- Perubahan alur autentikasi atau hak akses
- Perubahan yang mengubah tampilan fitur yang sudah ada

---

## 11. Catatan Proyek (Isi Manual)

Tambahkan detail spesifik proyek agar AI lebih akurat:

- **State management Flutter:** 
- **Struktur folder aktual Flutter:** 
- **Autentikasi API:** 
- **Peran/role pengguna:** 
- **Modul yang sudah ada:** 
- **Konvensi bahasa penamaan (ID/EN):** 
- **Perintah penting (migrate, build, test):** 
- **Hal yang pernah bermasalah dan perlu dihindari:** 
