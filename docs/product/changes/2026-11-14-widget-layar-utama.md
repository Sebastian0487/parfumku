# PRD Perubahan: Tahap 4 — Widget layar utama Android

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-11-14-widget-layar-utama.md` |
| **Tipe** | `Fitur baru` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-11-14 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (kode selesai; bagian native belum dikompilasi/diuji — menunggu pemohon di emulator) |
| **Ukuran (diisi agent)** | sedang–besar: kode native Android (Kotlin + XML) + paket baru |

## 1. Ringkasan dan Alasan

- **Tujuan:** mencatat semprot **tanpa membuka aplikasi** (pilar "nyaman"). Tahap 4 dari 4.

## 2. Rincian Fitur Baru

### F10. Widget "Semprot cepat"
- Widget Android ukuran 4×2 di layar utama: judul "Parfumku", **3 parfum** teratas urutan "Semprot cepat" (paling sering dipakai 30 hari), tiap baris: nama parfum + "hari ini N×".
- **Interaksi** — *menunggu keputusan pemohon (Bagian 8)*:
  - **A. Tap nama = langsung +1 semprot** tercatat di latar belakang, angka "hari ini N×" langsung bertambah; tap ikon aplikasi = buka aplikasi. *(saran agent)*
  - **B. Tap nama = buka aplikasi langsung ke sheet Semprot** parfum itu.
- Widget **diperbarui** setiap data berubah di aplikasi (semprot, tambah/jual/habis botol) dan saat aplikasi dibuka.
- Koleksi kosong → widget menampilkan "Tambah parfum di aplikasi".

### Data
- Tanpa perubahan skema. Widget membaca ringkasan yang disimpan aplikasi (id botol, nama, jumlah hari ini).

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** satu widget Android, pembaruan otomatis, interaksi sesuai pilihan.
- **Di luar cakupan:** iOS, widget ukuran lain, memilih parfum mana yang tampil di widget.
- **Tidak boleh berubah:** semua fitur & data yang ada.
- **Paket baru (perlu persetujuan):** `home_widget` (jembatan Flutter ↔ widget Android).

### Pendekatan yang dipertimbangkan
| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Tap = +1 semprot di latar belakang** | paling nyaman, benar-benar tanpa buka aplikasi | lebih rumit (kode latar belakang membuka database), tidak bisa memilih jumlah/tanggal | **saran agent** |
| B. Tap = buka sheet Semprot | sederhana, andal, bisa pilih jumlah | tetap membuka aplikasi | alternatif |

## 4. Kriteria Penerimaan

- [ ] Widget bisa ditambahkan dari daftar widget Android dan menampilkan 3 parfum teratas.
- [ ] Interaksi sesuai pilihan (A: 1 tap = 1 semprot tercatat & angka bertambah; B: tap membuka sheet Semprot parfum itu).
- [ ] Setelah semprot/jual/habis di aplikasi, widget ikut berubah.
- [ ] Koleksi kosong → teks ajakan.
- [ ] Fitur lama tidak berubah (seluruh test hijau).

## 5. Analisis Dampak *(diisi agent)*

| Area | Dampak | Bukti |
|---|---|---|
| Flutter | `features/home_widget/` (ringkasan widget + sinkronisasi + handler tap) | `lib/` |
| Android native | `AppWidgetProvider` Kotlin, layout XML, `appwidget-provider` XML, entri di `AndroidManifest.xml` | `android/app/src/main/` |
| Dependensi | `home_widget` | `pubspec.yaml` |
| Data | tidak ada perubahan skema | — |

- **Risiko utama:** bagian native **tidak bisa dites otomatis** di sini — hanya logika Dart (ringkasan, handler) yang dites; tampilan & tap widget diuji pemohon di emulator.
- **Perubahan MERUSAK?** tidak.

## 6. Rencana *(rinci di rencana implementasi terpisah)*

1. Logika Dart: ringkasan widget (3 parfum + hitungan hari ini) dan handler tap (unit test).
2. Sinkronisasi: kirim ringkasan ke widget saat data berubah.
3. Native Android: provider, layout, manifest.

## 7. Pengujian dan Verifikasi

- **Unit test:** ringkasan widget; handler tap (A) mencatat 1 semprot ke DB / (B) menghasilkan tautan ke parfum yang benar.
- **Tanpa build APK** (aturan pemohon); uji widget di emulator oleh pemohon.

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Tap nama parfum di widget: A (langsung +1 semprot) atau B (buka sheet Semprot)? | **A** (langsung +1 semprot) | 2026-11-14 |

## 9. Hasil *(diisi agent setelah selesai)*

- **Ringkasan:** widget Android "Parfumku" (4×2) dengan 3 parfum Semprot cepat dan "hari ini N×"; tap baris = +1 semprot lewat callback latar belakang `home_widget`; tap judul = buka aplikasi; koleksi kosong = ajakan. Aplikasi mengirim ulang isi widget setiap data koleksi/pemakaian berubah.
- **Dibuat:** `lib/features/home_widget/` (baris widget, handler tap, pusher, sinkronisasi + callback), `lib/core/db/open_app_database.dart`, `android/.../ParfumWidgetProvider.kt`, `res/layout/parfum_widget.xml`, `res/xml/parfum_widget_info.xml`, `res/drawable/parfum_widget_{background,row}.xml`, `res/values/parfum_widget_styles.xml`.
- **Diubah:** `main.dart` (daftar callback + `WidgetSync`), `db_providers.dart` (DB dibuka lewat `openAppDatabase()` dengan `shareAcrossIsolates`), `AndroidManifest.xml` (2 receiver), `pubspec.yaml` (`home_widget` 0.10.0).
- **Diverifikasi:** `flutter analyze` bersih; `flutter test` seluruhnya hijau (logika baris, URI, handler tap, sinkronisasi dengan pusher palsu).
- **Belum diverifikasi:** kompilasi Kotlin/XML, tampilan widget, tap di latar belakang, dan pembukaan DB lintas isolate — semuanya pertama kali teruji saat pemohon menjalankan `flutter run` di emulator. APK tidak dibangun (aturan pemohon).

## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-11-14
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada. Disetujui: paket `home_widget`, interaksi A.
