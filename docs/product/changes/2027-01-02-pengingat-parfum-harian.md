# PRD Perubahan: Pengingat parfum harian

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2027-01-02-pengingat-parfum-harian.md` |
| **Tipe** | `Fitur baru` (Android saja; perilaku yang ada tidak berubah) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2027-01-02 · **Prioritas:** sedang |
| **Status** | `Disetujui` (persetujuan lisan: "setuju, PRD disetujui, lanjut kerjakan") · implementasi selesai, belum diuji di perangkat |
| **Ukuran (diisi agent)** | sedang: 1 fitur baru + 3 paket + perubahan native Android |

## 1. Ringkasan dan Alasan
- **Tujuan:** tiap pagi HP memberi tahu parfum apa yang cocok dipakai hari ini, supaya koleksi benar-benar terpakai dan tidak cuma dipilih saat ingat membuka aplikasi.
- **Bentuk:** notifikasi harian di jam pilihan pengguna.

```
Parfumku · 07.00
Hari ini: Bleu de Chanel
Belum dipakai 3 minggu
[ Pakai ini ]
```

## 2. Rincian

**Isi dan aksi**
- Judul "Hari ini: {nama parfum}", isi = alasan dari `pickForToday` (lama tak dipakai, masih penuh, cocok untuk siang/malam).
- Ketuk notifikasi → membuka aplikasi di beranda (kartu "Hari ini" ada di beranda).
- Tombol **Pakai ini** → mencatat 1 semprotan botol tersebut tanpa membuka aplikasi, memakai ulang `handleWidgetTap(sprayUri(bottleId), db)` dan `pushWidgetFromDatabase` yang sudah dipakai widget.

**Cara penjadwalan (pilihan B: jadwalkan 7 hari ke depan)**
- Perencana murni (`lib/features/reminder/domain/reminder_planner.dart`) memanggil `pickForToday` untuk tiap hari ke depan pada jam pengingat. Setelah satu botol dipilih, botol itu dianggap "dipakai" pada hari itu di simulasi, supaya 7 hari tidak berisi parfum yang sama.
- Hasil: 7 notifikasi berisi parfum + 7 notifikasi umum berikutnya ("Sudah pilih parfum hari ini?"), total 14 notifikasi sekali-jalan. Bila aplikasi tidak dibuka lebih dari 7 hari, yang muncul teks umum.
- ID notifikasi = nomor hari (hari sejak 2020-01-01), sehingga notifikasi hari tertentu bisa dibatalkan tanpa menyentuh yang lain. Semua notifikasi pengingat diberi payload berawalan `reminder:`.
- Dijadwalkan ulang (batalkan semua pengingat, buat lagi) saat: aplikasi dibuka, pengaturan diubah, koleksi atau pemakaian berubah (aliran `bottleSnapshotsProvider`, di-debounce), dan setelah HP restart.
- **Lewati bila sudah dipakai:** jika hari itu sudah ada pemakaian (`lastUsedAt` hari ini pada botol mana pun), notifikasi hari ini tidak dibuat. Bila pemakaian dicatat dari widget atau tombol "Pakai ini" setelah jadwal dibuat, notifikasi hari ini dibatalkan (ID hari ini).
- Jam lewat hari ini → mulai dari besok. Tidak ada botol aktif → tidak ada jadwal.
- Penjadwalan tidak-tepat (`inexactAllowWhileIdle`): tanpa izin alarm tepat-waktu; bisa meleset beberapa menit.

**Pengaturan (layar Pengaturan, kartu baru "Pengingat harian")**
- Saklar aktif/nonaktif (bawaan nonaktif; izin notifikasi Android 13+ diminta saat saklar dinyalakan; bila ditolak, saklar kembali mati dengan pesan singkat).
- Pemilih jam (bawaan 07.00). Setiap hari, tanpa pilihan hari.
- Disimpan di tabel `Settings` yang ada (`reminderEnabled`, `reminderTime`), lewat metode baru di `SettingsRepository`. Tidak ada skema baru.
- Di web kartu ini tidak ditampilkan.

**Paket baru dan berkas native**
- `flutter_local_notifications`, `timezone`, `flutter_timezone`.
- `AndroidManifest.xml`: izin `POST_NOTIFICATIONS` dan `RECEIVE_BOOT_COMPLETED`, serta receiver yang dibutuhkan plugin.
- `android/app/build.gradle.kts`: `coreLibraryDesugaring` bila diwajibkan versi plugin yang dipilih (dicek di dokumentasi plugin saat implementasi).
- Platform: facade `reminder_platform.dart` dengan implementasi native dan stub web (pola sama dengan `catalog_platform.dart`), supaya bundel web tidak memuat plugin notifikasi.

**Berkas baru (perkiraan)**
`lib/features/reminder/domain/reminder_planner.dart` (murni, diuji), `.../data/reminder_scheduler_native.dart` dan `_web.dart` + facade, `.../ui/reminder_sync.dart` (mendengarkan pengaturan dan koleksi), `.../ui/reminder_card.dart` (kartu pengaturan), `test/features/reminder/reminder_planner_test.dart`.
Berkas lama yang disentuh: `main.dart` (inisialisasi), `settings_repository.dart` (+2 kunci), `settings_screen.dart` (+1 kartu), `widget_sync.dart` (pembatalan hari ini sesudah catat dari widget), `app.dart` (pasang `ReminderSync`), `pubspec.yaml`, `AndroidManifest.xml`, `build.gradle.kts`.

## 3. Di luar cakupan
Pemilihan hari aktif, beberapa pengingat sehari, cuaca hari-H di isi notifikasi (jadwal dibuat lebih dulu sehingga cuaca tidak dipakai), alarm tepat-waktu, notifikasi web/iOS, suara atau nada khusus, pengingat untuk hal lain (isi ulang, botol hampir habis).

## 4. Risiko
- **Mode hemat baterai** beberapa merek (Xiaomi, Oppo, Vivo) dapat menunda atau membuang notifikasi terjadwal; pengguna mungkin perlu mengizinkan "tanpa pembatasan baterai" untuk Parfumku.
- **Aksi latar belakang** ("Pakai ini") berjalan di isolate terpisah dan membuka database sendiri, sama seperti widget; harus diuji di perangkat.
- **Build web** bisa patah bila plugin ikut terkompilasi; diverifikasi lewat CI (tidak ada build lokal).
- Pilihan 7 hari tidak tahu cuaca dan pemakaian setelah jadwal dibuat (dikurangi dengan penjadwalan ulang dan pembatalan hari ini).
- Belum diuji di perangkat: pengguna menguji sendiri (tanpa build/test/run dari agen). Tes unit perencana ditulis tetapi tidak dijalankan agen.

## 5. Hasil implementasi
- Semua butir di bagian 2 dikerjakan. Selisih kecil dari rencana:
  - Ketuk badan notifikasi **membuka/melanjutkan aplikasi** di layar terakhir, tidak memaksa pindah ke beranda.
  - Ikon status bar: `ic_stat_parfumku` (siluet botol satu warna, `res/drawable`) + `res/raw/keep.xml` agar R8 tidak membuangnya di build rilis.
  - Pembatalan notifikasi hari ini dari widget ada di `widgetBackgroundCallback` (`widget_sync.dart`) lewat `cancelTodayReminder()`.
  - Zona waktu perangkat dari `flutter_timezone`; bila gagal terbaca dipakai `Asia/Jakarta`.
- `flutter analyze`: tidak ada masalah. Tes unit `test/features/reminder/reminder_planner_test.dart` ditulis tetapi tidak dijalankan agen.

## 6. Langkah uji manual
1. Pengaturan → "Pengingat harian" → nyalakan saklar → izin notifikasi muncul (Android 13+) → izinkan. Bila ditolak: saklar tetap mati dan muncul pesan.
2. Atur "Jam pengingat" 2–3 menit ke depan → notifikasi "Hari ini: {parfum}" muncul (bisa meleset beberapa menit).
3. Tombol **Pakai ini** → semprotan tercatat di botol itu (cek Riwayat/detail botol; widget ikut berubah), notifikasi hilang.
4. Catat parfum hari ini dari aplikasi atau widget **sebelum** jam pengingat → notifikasi hari itu tidak muncul; besok muncul lagi.
5. Ketuk badan notifikasi → aplikasi terbuka.
6. Restart HP → notifikasi terjadwal tetap muncul di jam yang ditentukan.
7. Matikan saklar → tidak ada notifikasi lagi.
8. Versi web: kartu "Pengingat harian" tidak tampil di Pengaturan.
