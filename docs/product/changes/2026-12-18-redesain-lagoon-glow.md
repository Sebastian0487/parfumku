# PRD Perubahan: Redesain aplikasi dengan Lagoon Glow

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-18-redesain-lagoon-glow.md` |
| **Tipe** | `Perombakan desain` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-18 · **Prioritas:** tinggi |
| **Status** | `Dikerjakan` (semua tahap selesai 2026-12-18, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | besar: tema global, navigasi, Beranda, lalu semua layar, dikerjakan dalam 3 tahap |

## 1. Ringkasan dan Alasan

- **Tujuan:** Parfumku tampil dengan gaya playful glass-and-glow **Lagoon Glow (LGDS)**: kartu gradien, bayangan berpendar sewarna benda, navigasi pil melayang, botol di panggung lengkung. Identitasnya playful dan tidak terbaca seperti template.
- **Konteks keputusan:** pemohon menyebut "Violet Glow", lalu memilih **Lagoon Glow** (struktur sama, palet teal/hijau daun/tangerine/berry di atas krem persik, font Onest + Syne) pada 2026-12-18. Violet Glow dan Racik hanya arsip.
- **Acuan desain:** `docs/design/lagoon-glow/` (`DESIGN.md`, `tokens.json`, `components/*/README.md` dan `preview.html`, papan `lagoon-glow.figcraft`, PNG pratinjau).
- **Akibat bila tidak dikerjakan:** aplikasi tetap bergaya "kertas dan pir" yang sudah tidak diinginkan, dan desain di `docs/design/` tidak pernah terpakai.

## 2. Rincian

### B. Perombakan desain

- **Layar/komponen terdampak:** semua layar lewat tema global. Dirombak langsung: navigasi bawah (`lib/app/shell.dart`), Beranda (`lib/features/home/ui/`), tombol, kartu, chip, kolom cari (`lib/core/widgets/`). Layar lain disesuaikan per kelompok: Koleksi, Coba, Keuangan, Profil, Preferensi, Pengaturan, Rekap, Insight.
- **Sekarang → diinginkan:**

| Hal | Sekarang | Diinginkan (LGDS) |
|---|---|---|
| Latar | krem `#FBF5EC` | krem persik `#FFF6EC` (`bg`) |
| Aksen | pir kuning, aubergine, koral | teal `brand`, hijau daun, tangerine, berry |
| Font | Outfit | Syne 700 untuk teks 24px ke atas, Onest untuk lainnya |
| Tombol | kartu tebal bertepi solid 5px (`PressButton`) | pil bergradien dengan glow sewarna, turun 2 sampai 4px saat ditekan |
| Kartu | putih, garis tepi `rule`, radius 24 | putih atau gradien (`g-brand`, `g-leaf`, `g-tangerine`, `g-berry`), tanpa garis tepi tebal, glow sewarna, radius 22 dan 28 |
| Navigasi | `BottomAppBar` berlekuk, Semprot di tengah | pil putih melayang 18px dari tepi, tab aktif lingkaran bergradien, Semprot bulat di tengah (hanya Beranda, perilaku tetap) |
| Panggung Beranda | tint warna cairan di atas krem lama | sama (warna mengikuti cairan), dasar disesuaikan ke `bg` baru dan lantai/pantulan sesuai LGDS |

- **Referensi visual:** `docs/design/lagoon-glow/lagoon-glow-hero.png`, `lgds-1-fondasi.png`, `lgds-2-komponen.png`, `lgds-3-pola.png`.
- **Boleh diubah:** `app_tokens.dart`, `app_theme.dart`, `pubspec.yaml` (font), `shell.dart`, widget bersama, tata letak dan warna di layar UI. **Tidak boleh diubah:** lihat Bagian 3.
- **Responsif & aksesibilitas:** aturan kontras di `DESIGN.md` (bagian Aksesibilitas) berlaku dan mengalahkan mockup Figma: label kecil putih tidak ditaruh di gradien terang (`leaf`, `tangerine`, `berry`); target sentuh minimal 44px; "kurangi animasi" mematikan gelombang dan memakai durasi 0 (sudah ada di `animated_bottle.dart`, dipertahankan). Teks sistem besar tidak boleh memotong nav atau tombol. Tema gelap tidak ada.

### Tahap pengerjaan

Tiap tahap diakhiri `flutter analyze` dan langkah uji manual; tahap berikutnya hanya dimulai setelah pemohon menguji.

1. **Fondasi:** token warna, gradien, glow, radius, spasi, dan durasi; font Onest + Syne dibundel; `ThemeData`; `GlowButton`, kartu, chip, kolom cari. Hampir semua layar berubah warna dan font.
2. **Cangkang dan Beranda:** navigasi pil melayang, Beranda (header, panggung, botol, kartu di bawahnya) memakai komponen baru.
3. **Layar lain**, tiga kelompok, tiap kelompok bisa diuji sendiri: (a) Koleksi dan detail parfum, formulir tambah, (b) Coba, Keuangan, Rekap, Insight, (c) Profil, Preferensi, Pengaturan, sheet dan dialog.

## 3. Ruang Lingkup dan Batasan

- **Dalam cakupan:** token, tema, font, komponen bersama, navigasi, Beranda, restyle semua layar yang ada, penghapusan `PressButton` setelah tidak dipakai, pembaruan dokumen desain teknis (satu baris).
- **Di luar cakupan:** tema gelap, fitur atau data baru, perubahan perilaku, ikon baru selain yang dibutuhkan nav, perubahan skema, widget layar utama Android (`home_widget`; bila warna ikut diubah, itu PRD terpisah).
- **Tidak boleh berubah:** data, tabel `drift`, logika semua fitur, perilaku tombol Semprot (tap = +1 semprot dengan Batalkan, tekan lama = sheet), perilaku botol dan animasi cairan, **warna cairan** (data dari keluarga aroma, bukan tema), isi cadangan dan impor.
- **Aset baru:** `assets/fonts/` Onest dan Syne (OFL), dan satu baris di `pubspec.yaml`. Tidak ada paket Dart baru.

### Pendekatan yang dipertimbangkan

| Pendekatan | Untung | Rugi | Keputusan |
|---|---|---|---|
| **A. Tiga tahap: fondasi, cangkang dan Beranda, layar lain** | tiap tahap bisa diuji di emulator, tampilan campuran tak terlalu lama | beberapa layar sementara baru setengah baru | **Dipilih (pemohon)** |
| B. Satu kali jalan | konsisten sejak awal | diff besar, sulit diuji dan dibatalkan, tanpa uji di emulator oleh agent | ditolak |
| C. Hanya ganti token dan font | cepat dan murah | navigasi, tombol, dan kartu tetap gaya lama, tidak terasa redesain | ditolak |

## 4. Kriteria Penerimaan

- [ ] Latar semua layar `#FFF6EC`, font Onest dan Syne terpakai: judul layar, nama parfum di hero, dan angka besar memakai Syne; teks lain Onest.
- [ ] Tombol utama berbentuk pil bergradien dengan glow sewarna, ditekan turun dan glow mengecil. Tombol tidak aktif tampak jelas nonaktif.
- [ ] Navigasi bawah berupa pil melayang. Tab aktif lingkaran bergradien; Semprot bulat di tengah hanya di Beranda dan perilakunya sama seperti sebelumnya.
- [ ] Tidak ada bayangan abu atau hitam (`rgba(0,0,0,..)`) pada kartu atau tombol; tidak ada garis tepi tebal atau garis penanda di sisi kartu.
- [ ] Satu layar memakai paling banyak dua gradien jenuh.
- [ ] Teks di atas gradien memenuhi tabel kontras `DESIGN.md` (teks isi minimal 4,5:1).
- [ ] Panggung dan botol Beranda tetap menampilkan cairan setinggi sisa, warna cairan tidak berubah, gelombang mati bila "kurangi animasi" aktif.
- [ ] Tidak ada ikon emoji.
- [ ] Data, hasil semprot, cadangan, dan impor tidak berubah; `flutter analyze` bersih di akhir tiap tahap.
- [ ] Layar di luar tahap yang sedang dikerjakan tidak rusak (hanya berubah lewat tema).

## 5. Analisis Dampak *(diisi agent, dengan bukti)*

| Area | Dampak | Bukti |
|---|---|---|
| Tema | `app_tokens.dart` (66 baris) dan `app_theme.dart` (169 baris) ditulis ulang dari nilai LGDS | `lib/core/theme/` |
| Penamaan token | Token palet lama dipakai di 43 file: `pear` 11, `paper` 11, `card` 16, `ink` 39, `rule` 9, `edge` 8, `gold` 4, `blue` 3, `coral` 1, `paper2` 5. Nama netral (`ink`, `inkMuted`) dipertahankan; nama palet diganti ke nama LGDS (`bg`, `surface`, `brand`, `leaf`, `tangerine`, `berry`) beserta pemakainya. | grep `AppTokens.` di `lib/` |
| Tombol | `PressButton` hanya dipakai `shell.dart` dan definisinya sendiri; diganti `GlowButton` baru | `lib/core/widgets/press_button.dart` |
| Navigasi | `BottomAppBar` + `CircularNotchedRectangle` di `shell.dart` diganti `Stack` dengan pil `Positioned` | `lib/app/shell.dart` |
| Beranda | `home_hero.dart` (437 baris): `_Stage` menghitung tint dari `AppTokens.paper`, `_EmptyHero` memakai `card` dan `edge`; botol memakai `paper`, `paper2`, `card` | `lib/features/home/ui/home_hero.dart`, `lib/features/bottle/ui/bottle_painter.dart` |
| Font | Outfit dibundel (3 berat). Onest dan Syne ditambah, `fontFamily` diganti, `displayFamily` baru. Di kode ada 13 pemakaian `fontFamily`/`fontSize`. | `pubspec.yaml`, `lib/` |
| Data / skema / API | tidak ada | |
| Test | `test/app/shell_test.dart` mencari `NavigationBar`, kemungkinan perlu disesuaikan | `test/app/shell_test.dart` |
| Dokumen | `docs/design/` belum di-commit; dokumen desain lama `docs/deisgn/design-system.md` (nama folder salah ketik) menggambarkan gaya lama | `git status` |
| Kompatibilitas versi lama | aman (tanpa perubahan data) | |

- **Risiko utama:** (1) kualitas visual hanya bisa dinilai pemohon di emulator karena agent tidak menjalankan aplikasi; (2) gradien dan glow bisa membuat daftar panjang berat atau ramai, jadi glow hanya di benda utama dan kartu berisi; (3) kontras gradien terang, ditangani dengan aturan di Bagian 2.
- **Perubahan MERUSAK terdeteksi?** tidak ada pada data. Nama token Dart berubah, itu internal.

## 6. Rencana *(diisi agent)*

0. Buat cabang `feat/redesain-glow`, commit `docs/design/` (termasuk arsip Racik dan Violet Glow, tanpa `.codegraph/`), lalu commit PRD ini.
1. **Tahap 1, fondasi:** tulis ulang `app_tokens.dart` sesuai `tokens.json`; font Onest + Syne ke `assets/fonts/` dan `pubspec.yaml`; `app_theme.dart` (warna, teks, kartu, tombol, chip, input, sheet, dialog); `glow_button.dart`, `glow_card.dart`, kolom cari dan chip bila perlu; ganti nama token di pemakainya.
2. **Tahap 2, cangkang dan Beranda:** `shell.dart` (nav pil melayang, Semprot tengah), `home_screen.dart`, `home_hero.dart`, `bottle_painter.dart` (warna kaca, lantai, pantulan), kartu Beranda.
3. **Tahap 3, layar lain** per kelompok a, b, c (lihat Bagian 2).
4. Penutup: hapus `press_button.dart` bila sudah tidak dipakai, perbarui dokumen desain teknis (satu baris), isi Bagian 9.

- **File baru:** `lib/core/widgets/glow_button.dart`, `lib/core/widgets/glow_card.dart` (nama final saat pengerjaan), `assets/fonts/Onest-*.ttf`, `assets/fonts/Syne-Bold.ttf`.
- **File lama yang disentuh:** `app_tokens.dart`, `app_theme.dart`, `pubspec.yaml`, `shell.dart`, `home_screen.dart`, `home_hero.dart`, `bottle_painter.dart`, `animated_bottle.dart`, layar di Bagian 2 sesuai tahap; `press_button.dart` dihapus di akhir.
- **Perintah yang perlu dijalankan:** `flutter pub get` (setelah `pubspec.yaml` berubah) dan `flutter analyze`. Tidak ada `build_runner`. Aplikasi dan test dijalankan pemohon.

## 7. Pengujian dan Verifikasi

- **Agent:** `flutter analyze` di akhir tiap tahap. Tidak menjalankan test atau aplikasi dan tidak menulis test baru (aturan pemohon).
- **Test lama yang kemungkinan perlu disesuaikan:** `test/app/shell_test.dart` (navigasi bukan `NavigationBar` lagi, perlu cari lewat label atau key). Test lain bergantung pada teks dan key, bukan warna.
- **Uji manual oleh pemohon:** daftar bernomor per tahap di akhir tiap tahap, minimal: buka tiap tab, tekan tombol utama, tap dan tekan lama Semprot, geser antar parfum di Beranda, coba teks sistem besar, nyalakan "kurangi animasi".

## 8. Pertanyaan Terbuka dan Keputusan

| Pertanyaan atau keputusan (agent) | Jawaban/keputusan (pemohon) | Tanggal |
|---|---|---|
| Palet dan font: Violet Glow atau Lagoon Glow | **Lagoon Glow** | 2026-12-18 |
| Tiga tahap (fondasi, cangkang dan Beranda, layar lain) | Setuju | 2026-12-18 |
| Boleh mengunduh Onest dan Syne (lisensi OFL) dari Google Fonts sekali ke `assets/fonts/`, seperti Outfit dulu? | Ya | 2026-12-18 |
| Nama token Dart diganti ke nama LGDS (`pear`→`tangerine`/`brand` dst.) beserta pemakainya, bukan mempertahankan nama lama? (usulan agent: ganti, supaya kode dan dokumen desain sama) | Ya, ganti | 2026-12-18 | |
| Tema gelap di luar cakupan (usulan agent; LGDS menandainya "usulan, belum teruji") | Ya | 2026-12-18 |
| Warna ikon dan tampilan widget layar utama Android tidak diubah di PRD ini | Ya | 2026-12-18 |

## 9. Hasil *(diisi agent setelah selesai)*

**Tahap 1 (fondasi), 2026-12-18:**
- **Dibuat:** `lib/core/widgets/glow_button.dart` (varian brand, tangerine, soft, glass; pil atau bulat; turun 2px saat ditekan), `lib/core/widgets/glow_card.dart` (kartu putih atau gradien dengan glow sewarna), `assets/fonts/Onest-{Regular,Medium,SemiBold,Bold}.ttf` dan `Syne-Bold.ttf` (instance statis dari font variabel Google Fonts, OFL-Onest.txt dan OFL-Syne.txt).
- **Diubah:** `app_tokens.dart` dan `app_theme.dart` ditulis ulang (token LGDS, gradien, glow, `ThemeData`); `pubspec.yaml` (font); `shell.dart` (hanya tombol Semprot memakai `GlowButton` dan warna tab aktif); `bottle_painter.dart`, `animated_bottle.dart`, `home_hero.dart`, `home_prefs_screen.dart`, `profile_avatar.dart` (hanya nama token). Nama token lama diganti: `paper`→`bg`, `card`→`surface`, `paper2`→`surfaceTint`, `rule`→`line`, `edge`→`inkFaint`, `pear`→`brandLight` (sementara, isi yang diberi teks `ink`).
- **Dihapus:** `press_button.dart` dan font Outfit.
- **Keputusan agent:** gradien tombol dan kartu teal memakai `brand`→`brandDeep` (`gBrandDeep`), bukan `brandLight`→`brandDeep` di mockup, supaya teks putih lolos kontras 4,5:1. Tombol tangerine berteks `ink` (putih di tangerine hanya 3,0:1). `FilledButton` bawaan jadi pil teal dengan bayangan berwarna (bukan gradien).
- **Diverifikasi:** `flutter analyze` bersih. Aplikasi dan test tidak dijalankan.

**Tahap 2 (cangkang dan Beranda), 2026-12-18:**
- **Dibuat:** `lib/core/widgets/round_icon_button.dart` (tombol ikon bulat putih 42px, area sentuh 44px).
- **Diubah:**
  - `shell.dart`: navigasi pil putih melayang 18px dari tepi dengan `shadowNav`. Tab aktif berupa lingkaran `gLeaf` berpendar dengan ikon putih. Tombol Semprot (`GlowButton` tangerine 72px) menonjol setengah di atas pil, hanya di Beranda, dan perilakunya tidak berubah. Bar menyisakan ruang sendiri, jadi isi layar tidak tertutup.
  - `home_hero.dart`: tombol preferensi dan tombol berikutnya jadi `RoundIconButton`. Panggung lengkung berupa gradien vertikal dari warna cairan (selalu lebih terang dari cairan) dengan glow sewarna cairan, foto aroma tetap. Penanda halaman aktif berwarna teal. Kartu koleksi kosong tanpa garis tepi.
  - `animated_bottle.dart` dan `bottle_painter.dart`: badge persen putih dengan bayangan lembut; garis tutup botol memakai `goldDeep` (token baru, `gold` LGDS terlalu pucat di panggung terang).
  - `recap_home_card.dart`: kartu progres teal (`GlowCard` tone brand). `home_screen.dart`: margin layar 18px.
- **Test lama disesuaikan:** `test/app/shell_test.dart` mencari tab lewat `InkWell` berlabel, bukan `NavigationBar`. Tidak dijalankan.
- **Belum dikerjakan:** garis putus-putus badge level dan chip kaca di puncak lengkung (tidak ada di Beranda sekarang, bukan bagian PRD ini).
- **Diverifikasi:** `flutter analyze` bersih.
**Tahap 3a (Koleksi, detail parfum, tambah parfum), 2026-12-18:**
- **Dibuat:** `lib/core/widgets/search_field.dart` (kolom cari pil 54px), `lib/features/collection/ui/perfume_badge.dart` (ikon kotak 52px bergradien warna keluarga aroma + `perfumeColor`).
- **Diubah:** `collection_screen.dart` dan `perfume_detail_screen.dart` (kartu `GlowCard`, tombol Tambah dan Tambah botol jadi `GlowButton` tangerine berteks `ink`, margin 18px, tombol Hapus di dialog berwarna `danger`), `add_perfume_screen.dart` (`SearchField`, hasil cari berupa list tile dengan ikon gradien, key `catalogSearchField` tetap), `remaining_bar.dart` (bar pil 10px), `empty_state.dart` (ikon tetes di lingkaran lembut), `accord_picker.dart` (angka urutan terbaca di chip terpilih), `app_theme.dart` (warna label chip terpilih lewat `WidgetStateColor`).
- **Diverifikasi:** `flutter analyze` bersih.

**Tahap 3b (Coba, Keuangan, Rekap, Insight), 2026-12-18:**
- **Diubah:**
  - `app_card.dart`: kini membungkus `GlowCard` putih, sehingga semua kartu isi (Beranda, Coba, Keuangan, Insight) berbayangan lembut tanpa garis tepi.
  - `perfume_summary.dart`: ikon aroma di kiri; dipakai tab Ide dan Mau dicoba.
  - `try_list_tab.dart`, `ideas_tab.dart`: margin 18px; `catalog_picker_sheet.dart`: `SearchField`.
  - `finance_screen.dart`: ringkasan jadi kartu teal dengan angka bersih besar (Syne), transaksi jadi kartu dengan ikon gradien (hijau daun untuk penjualan, tangerine untuk belanja).
  - `recap_cards.dart`, `recap_screen.dart`: bidang warna dengan dua lingkaran halo lembut, angka besar Syne, tombol Bagikan putih, bar cerita berbentuk pil.
  - `dna_card.dart`, `balance_card.dart`, `idle_bottle_card.dart`, `scent_profile_screen.dart`: `GlowCard` dan ikon dalam lingkaran lembut.
  - `app_theme.dart`: `TabBarTheme` (teal, tanpa garis bawah tebal), ikon chip terpilih putih, warna kontainer sekunder untuk tombol tonal.
- **Diverifikasi:** `flutter analyze` bersih.

**Tahap 3c (Profil, Preferensi, Pengaturan, sheet dan dialog), 2026-12-18:**
- **Diubah:**
  - `profile_screen.dart`: foto profil dibingkai cincin gradien teal berpendar; menu Preferensi dan Pengaturan jadi kartu dengan ikon gradien (`_MenuTile`).
  - `home_prefs_screen.dart`: tiap slot Beranda berupa kartu; tombol aksi (botol, warna, latar) berupa kotak lembut dan "Simpan ubahan" bergradien teal; pilihan botol dan latar yang terpilih ditandai kartu putih bergaris teal 2,5px (bukan lagi isi terang dan garis ink).
  - `settings_screen.dart`: bagian cadangan dalam kartu, tombol "Ganti data" di dialog impor berwarna `danger`.
  - `spray_counter.dart`: tombol Semprot besar jadi `GlowButton` tangerine bulat 140px, tombol kurangi jadi `RoundIconButton` (key `sprayButton` dan `minusButton` tetap).
  - `usage_history.dart`: tombol Hapus di dialog berwarna `danger`; `verdict_sheet.dart`, `sell_bottle_sheet.dart`, `catalog_picker_sheet.dart`, `perfume_detail_screen.dart` (sheet tambah botol): margin sheet 18px.
- **Tidak diubah:** `calibrate_dialog.dart`, `spray_sheet.dart`, dan dialog lain; sudah mengikuti tema (dialog radius 28, tombol pil).
- **Diverifikasi:** `flutter analyze` bersih.

**Revisi bayangan, 2026-12-18 (permintaan pemohon):**
- Semua glow dan bayangan berwarna dihapus dari kartu, tombol (`GlowButton`, `FilledButton`), chip, kolom cari, tombol ikon, navigasi pil, tab aktif, dan cincin foto profil. Pemisah dari latar krem berupa garis rambut `line` 1px (kartu putih, pil nav, chip, kolom cari, tombol ikon bulat, kartu kosong).
- Bayangan yang tersisa hanya di sekitar botol: glow panggung Beranda (warna cairan), lantai dan pantulan botol (`bottle_painter.dart`), dan lencana persen (`AppTokens.shadowBottle`).
- Token `shadow-*` dan `glow-*` dihapus dari `app_tokens.dart`. Catatan revisi ditambahkan di `docs/design/lagoon-glow/DESIGN.md`.
- Kriteria penerimaan "tanpa bayangan abu/hitam" dan "bayangan sewarna benda" digantikan oleh revisi ini.

**Revisi palet, 2026-12-18 (permintaan pemohon: "lebih simpel, kombinasi biru"):**
- Hanya nilai warna di `app_tokens.dart` yang diganti; nama token dan semua pemakai tidak berubah. Latar krem hangat jadi putih kebiruan (`bg` #F3F7FD, `surfaceTint` #E2ECFA, `line` #DCE6F3), `ink` navy #0F1E33. `brand` teal jadi biru #1F5FD6 (putih di atasnya 5,7:1), `brandDeep` #173F9E, `brandLight` #5B93F0. `leaf` (tab aktif, ikon penjualan) jadi biru langit #1E88D8, `berry` jadi indigo #5B5BD6. Aksen hangat satu-satunya tetap `tangerine` (tombol Semprot, Tambah, bahaya).
- Token tak terpakai `pink`, `amberDeep`, `gStage`, `gFloor` dihapus. Warna cairan keluarga aroma (data) tidak berubah.
- `docs/design/lagoon-glow/tokens.json` dan PNG pratinjau masih palet lama; yang berlaku di kode adalah `app_tokens.dart`.

**Revisi tombol Semprot nav, 2026-12-18:** tombol Semprot di bar navigasi Beranda (`shell.dart`) berganti dari varian `tangerine` ke `brand` (biru, ikon putih). Tombol Semprot besar di `spray_counter.dart` dan tombol Tambah belum diubah (masih oranye).

**Revisi font, 2026-12-18 (permintaan pemohon: "lebih simpel, clean"):** Syne dihapus; seluruh teks, termasuk judul dan angka besar, memakai Onest (bobot 400 sampai 700). Token `displayFamily`, entri font Syne di `pubspec.yaml`, `Syne-Bold.ttf`, dan `OFL-Syne.txt` dihapus. Ukuran dan jarak huruf tidak diubah.


## 10. Persetujuan

- **Disetujui oleh:** pemohon · **Tanggal:** 2026-12-18
- **Perubahan merusak / di luar cakupan yang disetujui eksplisit:** tidak ada. Disetujui: unduhan font Onest dan Syne, penggantian nama token Dart.
