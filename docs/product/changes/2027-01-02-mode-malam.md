# PRD Perubahan: Mode malam (tampilan gelap)

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2027-01-02-mode-malam.md` |
| **Tipe** | `Fitur baru` + `Refaktor warna` (pindah warna netral dari konstanta ke tema; tampilan terang tidak berubah) |
| **Pemohon** | pemilik proyek · **Tanggal:** 2027-01-02 · **Prioritas:** sedang |
| **Status** | `Disetujui` (persetujuan lisan: "setuju, PRD disetujui, lanjut kerjakan") · implementasi selesai, belum diuji di perangkat |
| **Ukuran (diisi agent)** | besar: 1 berkas tema baru + ±28 berkas UI disentuh mekanis |

## 1. Ringkasan dan Alasan
- **Tujuan:** aplikasi nyaman dipakai malam hari atau saat HP memakai mode gelap, di Android dan web.
- **Masalah teknis:** warna netral (teks, latar, kartu, garis) dipakai langsung sebagai konstanta `AppTokens.ink/surface/...` di ±28 berkas UI, bukan dari tema. `darkTheme` saja tidak mengubah bagian itu (teks gelap di latar gelap). Karena itu warna netral dipindah ke `ThemeExtension`.

## 2. Rincian

**Pilihan tampilan**
- Layar Pengaturan, bagian baru "Tampilan": tiga pilihan *Ikuti sistem* (bawaan), *Terang*, *Gelap* (`SegmentedButton`).
- Disimpan di tabel `Settings` yang ada, kunci `themeMode` (`system` | `light` | `dark`), lewat `SettingsRepository` (`watchThemeMode`, `setThemeMode`). Tidak ada skema baru.
- `App` membaca `themeModeProvider` dan memasang `theme`, `darkTheme`, `themeMode` di `MaterialApp.router`.

**Mekanisme warna**
- `lib/core/theme/app_colors.dart`: `AppColors extends ThemeExtension<AppColors>` berisi `bg`, `surface`, `surfaceTint`, `ink`, `inkMuted`, `inkFaint`, `line`, `brandText` (pengganti `brandDeep` sebagai warna teks/tautan), `glassFill`, `glassEdge`; instans `light` dan `dark`; ekstensi `context.colors`.
- Nilai `AppColors.light` **sama persis** dengan konstanta sekarang, sehingga tampilan terang tidak berubah. Konstanta `AppTokens` netral tetap ada (dipakai `AppColors.light` dan tempat yang sengaja tetap terang, lihat di bawah).
- `buildAppTheme()` menjadi `buildAppTheme(Brightness)`; seluruh `ThemeData` (AppBar, kartu, dialog, tombol, chip, tab, nav, kolom isian) memakai `AppColors` yang sesuai.
- ±28 berkas UI diganti dari `AppTokens.<netral>` ke `context.colors.<netral>`; penganalisis menandai setiap `const` yang jadi tidak valid.

**Palet gelap (usulan; kontras dihitung, diverifikasi ulang saat implementasi)**

| Peran | Terang | Gelap | Kontras gelap |
|---|---|---|---|
| `bg` | `#F3F7FD` | `#0B1320` | — |
| `surface` | `#FFFFFF` | `#131E30` | — |
| `surfaceTint` | `#E2ECFA` | `#1B2A42` | — |
| `ink` | `#0F1E33` | `#E8EEF8` | 16,0 / 14,3 / 12,4 (bg / surface / tint) |
| `inkMuted` | `#55657D` | `#9DB0CB` | 8,4 / 7,6 / 6,5 |
| `inkFaint` | `#8190A8` | ≈`#7D90AD` (dicek ≥ 4,5:1 di `surface`) | — |
| `line` | `#DCE6F3` | `#26364F` | (garis, bukan teks) |
| `brandText` | `#173F9E` | `#8DB4F7` | 8,0 di `surface` |

- Biru merek `#1F5FD6` dan jingga `#F26B21` tetap sebagai isian tombol (teks putih di biru 5,7:1). Teks jingga di gelap dicek terhadap `surface` (5,5:1). Warna status (`success`, `warning`, `danger`) diberi varian lebih terang di gelap bila kontras < 4,5:1.
- Bilah status/navigasi Android mengikuti mode (ikon terang di gelap, gelap di terang) lewat `AppBarTheme.systemOverlayStyle`.

**Sengaja tidak berubah (keputusan pemilik: "tetap seperti sekarang")**
- Ilustrasi botol: `BottlePainter`, `hero_stage` (panggung terang), ornamen, dan warna cairan (warna data keluarga aroma). Hanya latar di sekitarnya mengikuti tema.
- Gambar yang dibagikan/diekspor (`bottle_share_card`) dan kartu Rekap yang punya latar berwarna sendiri: tetap tampil sama di kedua mode, supaya hasil yang dibagikan konsisten.
- Widget layar utama Android.

**Tambahan kecil**
- Layar pembuka Android: `drawable-night/launch_background.xml` (dan `drawable-night-v21` bila `drawable-v21` dipakai) berlatar `#0B1320`, agar tidak berkedip putih saat HP mode gelap. Tema malam (`values-night`) sudah ada.
- Web: `<meta name="theme-color">` tetap; `manifest.json` tidak berubah.

**Berkas baru**
`lib/core/theme/app_colors.dart`, `lib/features/settings/ui/theme_mode_provider.dart` (atau di berkas providers yang ada bila lebih sesuai), `lib/features/settings/ui/appearance_section.dart`, `test/core/theme/app_colors_test.dart` (kontras palet gelap ≥ ambang dan `light` sama dengan konstanta lama).

**Berkas lama yang disentuh**
`lib/core/theme/app_theme.dart`, `lib/app/app.dart`, `settings_repository.dart`, `settings_screen.dart`, dan ±28 berkas UI yang memakai warna netral (daftar lengkap dari pencarian `AppTokens.(ink|inkMuted|inkFaint|surface|surfaceTint|line|bg|brandDeep|glass*)`), serta dua berkas drawable Android.

## 3. Di luar cakupan
Panggung dan ilustrasi botol versi gelap, tema warna lain, jadwal otomatis gelap-terang berdasarkan jam, widget layar utama versi gelap, kartu bagikan versi gelap, perubahan palet terang.

## 4. Risiko
- **Tidak bisa dilihat oleh agen.** Tidak ada build/run/test dari agen, jadi tampilan gelap diperiksa lewat hitungan kontras, bukan mata. Layar dengan kanvas (roda DNA aroma, lencana, kartu botol) paling mungkin butuh penyesuaian setelah Anda melihatnya.
- **Perubahan lebar.** Menyentuh ±28 berkas lama. Dikerjakan mekanis (ganti token, tidak mengubah logika) dan diperiksa `flutter analyze`.
- **Panggung botol terang di tengah layar gelap** akan terlihat seperti panel terang. Ini disengaja untuk versi pertama.
- Widget test yang membandingkan warna tertentu (bila ada) mungkin perlu disesuaikan; tes tidak dijalankan agen.

## 5. Hasil implementasi
- Semua butir bagian 2 dikerjakan. Selisih dari rencana:
  - Palet punya dua warna tambahan: `leafText` (teks tombol kaca), `success`, dan `dangerText` (garis/teks galat di gelap). `glassFill/glassEdge` tidak dibuat karena tidak dipakai di luar tema.
  - `inkFaint` gelap = `#8094B0` (5,4:1 di kartu, 4,7:1 di area tint).
  - Layar pembuka Android: `values-night` yang sudah ada sudah memberi latar gelap (hitam), jadi `drawable-night` tidak ditambah.
  - Web: gaya `prefers-color-scheme: dark` pada `html, body` di `web/index.html` supaya tidak berkedip putih sebelum Flutter tampil.
- Warna yang sengaja tetap konstanta (tidak mengikuti mode): teks/ikon di atas isian tetap (mis. teks gelap di atas gradien jingga/biru langit di `GlowButton`/`GlowCard`, ikon di lencana parfum, centang di bulatan warna latar, avatar), lencana persen di botol (kapsul putih, teks gelap), panggung botol, ilustrasi botol, kartu bagikan, dan kartu Rekap.
- `flutter analyze`: tidak ada masalah. Tes unit palet (`test/core/theme/app_colors_test.dart`) ditulis tetapi tidak dijalankan agen.

## 6. Langkah uji manual
1. Pengaturan → Tampilan: pilih **Gelap** → seluruh aplikasi berlatar gelap; pilih **Terang** → sama seperti sebelum fitur ini; pilih **Ikuti sistem** lalu ganti mode gelap di HP (aplikasi terbuka) → ikut berubah.
2. Buka satu per satu: Beranda (kartu Hari ini, kartu Keseimbangan dan botol lama, bilah navigasi bawah), Koleksi (cari, filter), Tambah parfum, Detail botol, Bandingkan, Keuangan, Profil, Preferensi beranda, Rekap, Pengaturan (termasuk kartu pengingat), dialog dan sheet.
3. Periksa: teks terbaca di semua kartu; tidak ada kotak putih mencolok selain panggung botol dan kapsul persen; kolom isian, chip, dan tombol terbaca; SnackBar terbaca; bilah status HP berikon terang di gelap.
4. Pilihan tersimpan setelah aplikasi ditutup dan dibuka lagi.
5. Web: sama seperti di atas; saat halaman dimuat di HP mode gelap tidak ada kilatan putih panjang.
