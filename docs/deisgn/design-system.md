# design-system.md

> **Acuan desain aktif:** Lagoon Glow, lihat `docs/design/lagoon-glow/DESIGN.md` dan `tokens.json`. Kode tema: `lib/core/theme/`.

Acuan desain UI proyek: token, komponen, dan pola layar yang **sudah ada**, agar fitur baru tampil selaras dan tidak terlihat seperti template generik buatan AI.

**Status:** `TEMPLATE` → ganti menjadi `TERISI · <tanggal> · commit <hash>` setelah dibuat.
**Sumber desain (diisi pemilik proyek):** `<Figma/URL | tidak ada>` · **Tangkapan layar acuan:** `<folder | tidak ada>`

> **Aturan pakai (tetap ada setelah terisi)**
> - **Konsistensi mengalahkan kreativitas.** Tugas agent membuat layar baru yang tampak dibuat tim yang sama, bukan mendesain ulang.
> - Ambil semua nilai visual dari **token/tema proyek**. Dilarang hardcode warna, ukuran font, jarak, atau radius bila token tersedia.
> - Cari komponen yang ada (Bagian 5) **sebelum** membuat baru; tiru **layar acuan** (Bagian 6) untuk pola yang sama.
> - **Jangan mengubah nilai token atau komponen yang ada.** Butuh nilai baru → tambah token baru.
> - Jangan mengubah tampilan fitur lama kecuali diminta.
> - Agent tidak selalu bisa melihat UI: verifikasi lewat preview/golden/menjalankan app, atau minta pengguna meninjau. Jangan mengklaim "sudah bagus".
> - Sumber kebenaran adalah kode tema; bila berbeda, kode yang benar: perbaiki dokumen. Baca **sekali per sesi**, hanya saat tugas menyentuh tampilan.

<!--
=====================================================================
INSTRUKSI PENGISIAN (untuk AI agent) — HAPUS BLOK INI SETELAH DOKUMEN TERISI
=====================================================================
Diisi OLEH AGENT dari kode. Jangan menciptakan token atau menilai estetika.

SUMBER
- Tema/token: `ThemeData(`, `ColorScheme`, `TextTheme`, `ThemeExtension`, `useMaterial3`, `darkTheme`; file seperti `app_theme`, `colors`, `spacing`/`dimens`/`sizes`, `typography`, `constants`.
- Komponen: folder widget bersama (`shared/widgets`, `core/widgets`, `common`, `components`).
- Layar: halaman di tiap fitur. Aset: `assets/` dan bagian `flutter: assets:` di `pubspec.yaml`. Teks: l10n/ARB.

LANGKAH
1. Karakter dasar yang TERDETEKSI saja (Material 3 atau bukan, ada mode gelap, font family) -> Bagian 1. "Kesan/kepadatan/nada" = selera manusia: kosongkan dengan `? diisi pemilik proyek`.
2. Token: salin NAMA dan NILAI persis (warna, tipografi, spasi, radius, elevasi, ikon, gerak) -> Bagian 2. Petakan ke peran semantik hanya bila tersurat di kode; bila tidak, tulis apa adanya.
3. Tema: lokasi berkas, mode terang/gelap, sub-theme, ThemeExtension -> Bagian 3.
4. Komponen: satu baris per widget bersama (nama, path, parameter penting, varian) -> Bagian 5. "Pakai saat / jangan pakai untuk" hanya bila jelas dari nama/penggunaan, selain itu `?`.
5. Layar acuan: pilih satu layar paling rapi/konsisten untuk tiap pola (daftar, form, detail, kosong/error/loading, dialog, beranda); ukurannya: paling banyak memakai komponen/token bersama, paling sedikit nilai hardcode -> Bagian 6. Tandai "dipilih agent; tinjau".
6. Kandidat token: nilai hardcode berulang (mis. `Color(0x...)`, `fontSize:` literal, `EdgeInsets` angka sama di banyak berkas) -> Bagian 4 sebagai daftar saja. JANGAN memperbaikinya.
7. Aset/ilustrasi: lokasi, format, konvensi nama yang terlihat -> Bagian 9.

ATURAN
- Bukti: tiap nilai berasal dari berkas yang dibaca. Tidak yakin -> `?`. Tidak ada -> `? tidak ditemukan`.
- Dua sumber bertentangan (mis. dua definisi warna primer) -> tulis yang dipakai tema aktif, tandai KONFLIK, masukkan Bagian 11.
- Jangan menyalin kode widget; hanya nama, path, parameter. Jangan mengubah file selain dokumen ini.
- Hapus placeholder `<...>` yang tak terpakai.

SETELAH SELESAI
- Isi Status, hapus blok ini, laporkan (maks. 8 baris), perbarui Status Bootstrap di AGENTS.md.
=====================================================================
-->

## 1. Karakter Dasar

- **Gaya dasar:** `<Material 3 | Material 2 | Cupertino | kustom>` · **Mode:** `<terang saja | terang+gelap>` · **Font:** `<>`
- **Kesan, kepadatan, nada teks UI:** `? diisi pemilik proyek`

## 2. Token

Sumber kebenaran: `<path tema>`. Bagian ini ringkasan.

| Kategori | Token | Nilai | Dipakai untuk |
|---|---|---|---|
| Warna | `<nama>` | `<#>` | `<peran, bila tersurat>` |
| Tipografi | `<nama>` | `<font/ukuran/berat>` | |
| Spasi | `<nama>` | `<>` | |
| Radius | `<nama>` | `<>` | |
| Elevasi | `<nama>` | `<>` | |
| Ikon | `<set + ukuran>` | | |
| Gerak | `<durasi/kurva>` | | |

## 3. Tema

- Lokasi: `<path>` · Terang/gelap: `<>` · Sub-theme komponen: `<daftar>` · `ThemeExtension`: `<nama + path>`
- Akses lewat `Theme.of(context)` / ekstensi konteks proyek, bukan konstanta langsung di widget.

## 4. Aturan Penggunaan Token

- Aksi utama per layar: **satu** (tombol primer); sisanya sekunder/teks.
- Hierarki dibentuk lewat ukuran, berat, dan spasi, bukan tambahan warna dan bayangan.
- Warna status hanya untuk status; jarak kelipatan unit spasi proyek.
- Nilai baru dibutuhkan → **tambah token baru** di tema (nama semantik) lalu pakai; jangan menyisipkan angka di widget.

**Kandidat token** (nilai hardcode berulang; untuk dipertimbangkan, bukan diperbaiki otomatis):
- `<nilai + jumlah berkas>`

## 5. Inventaris Komponen

Cari di sini dulu. Satu baris per komponen.

| Komponen | Path | Varian/parameter penting | Pakai saat | Jangan pakai untuk |
|---|---|---|---|---|
| `<>` | `<>` | `<>` | `<>` | `<>` |

Komponen belum ada → file terpisah di folder komponen bersama, memakai token, parameter minimal. Jangan menyalin-tempel gaya ke layar.

## 6. Pola Layar dan Layar Acuan

Tiru layar acuan, jangan menciptakan susunan baru. *Dipilih agent; pemilik proyek meninjau.*

| Pola | Layar acuan | File | Struktur singkat |
|---|---|---|---|
| Daftar | `<>` | `<>` | `<>` |
| Form | `<>` | `<>` | `<>` |
| Detail | `<>` | `<>` | `<>` |
| Kosong / error / loading | `<>` | `<>` | `<>` |
| Dialog / bottom sheet | `<>` | `<>` | `<>` |
| Beranda | `<>` | `<>` | `<>` |

Setiap layar wajib punya state **loading, kosong, error (dengan coba lagi), sukses**. Form: validasi inline, tombol nonaktif saat proses (cegah tap ganda), umpan balik hasil.

## 7. Responsif dan Aksesibilitas

- `LayoutBuilder` / `MediaQuery.sizeOf(context)`; uji layar kecil, landscape, keyboard terbuka, teks besar (`textScaler`). **Tidak boleh ada overflow.** `SafeArea` untuk area sistem.
- Target sentuh **≥ 48×48 dp**; kontras memadai; ikon tanpa teks diberi `Semantics`/tooltip; informasi tidak hanya lewat warna; hormati pengaturan sistem.

## 8. Teks UI

- Ringkas, jelas, konsisten dengan nada proyek dan `glossary.md`. Pesan error: apa yang terjadi + apa yang bisa dilakukan, tanpa istilah teknis mentah.
- Tombol berupa kata kerja spesifik (`Simpan`, `Ajukan`), bukan `OK`/`Submit` generik. Lewat localization bila proyek memakainya.

## 9. Aset dan Ilustrasi

- Lokasi: `<assets/...>` · Format & konvensi nama: `<>` · Gaya ilustrasi: `? diisi pemilik proyek`
- Aset baru mengikuti gaya dan ukuran aset yang ada, didaftarkan di `pubspec.yaml`. Jangan menambah ilustrasi/dekorasi yang tidak diminta.

## 10. Hal yang Dilarang (Anti "AI Slop") dan Checklist

**Dilarang:** gradien/bayangan tebal/glow/blur berlebihan · kartu bersarang tanpa fungsi · emoji atau ikon dekoratif sebagai elemen UI · warna di luar token, palet baru tanpa persetujuan · animasi dekoratif atau yang memperlambat tugas · teks bergaya marketing · statistik/banner/badge/ilustrasi tambahan yang tidak diminta · layout generik "template dashboard" yang beda dari layar lain · nilai hardcode yang melewati token · mengubah tampilan fitur lama sebagai "perbaikan sekalian".

**Checklist sebelum menyerahkan perubahan UI:**
- [ ] Semua nilai visual dari token; tak ada hardcode baru
- [ ] Komponen yang ada dipakai ulang; komponen baru berupa file terpisah
- [ ] Mengikuti layar acuan untuk pola yang sama
- [ ] State loading, kosong, error, sukses ada
- [ ] Tanpa overflow; target sentuh ≥ 48 dp
- [ ] Teks sesuai nada dan glosarium; lewat localization bila ada
- [ ] Tak ada elemen/dekorasi yang tidak diminta; fitur lama tidak berubah
- [ ] Hasil visual diverifikasi atau diminta ditinjau pengguna

## 11. Perlu Dikonfirmasi

Daftar `?` dan **KONFLIK** (termasuk bagian "diisi pemilik proyek"). Hapus butir setelah dikonfirmasi.

- `<butir: apa yang tidak pasti + temuan yang bersaing + berkas buktinya>`

## 12. Pemeliharaan

- Perbarui saat ada token, komponen, atau pola layar baru (satu baris, pada tugas yang sama).
- Terasa usang → minta "segarkan dokumen teknis": agent menganalisis ulang dan **hanya mengubah baris yang berbeda**.
