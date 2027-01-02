# Panduan Logo Parfumku — "Flakon Mekar"

**Ide:** botol parfum yang jendela kacanya berbentuk empat kelopak mekar. Empat kelopak = empat keluarga aroma sekaligus kisi koleksi. Satu kelopak jingga = parfum yang dipakai hari ini.

## 1. Warna

| Nama | HEX | RGB | Pemakaian |
|---|---|---|---|
| Biru Parfumku | `#1F5FD6` | 31, 95, 214 | badan botol, warna utama |
| Jingga Hari Ini | `#F26B21` | 242, 107, 33 | hanya satu kelopak; jangan dipakai sebagai latar besar |
| Tinta | `#0F1E33` | 15, 30, 51 | tulisan "Parfumku" pada latar terang |
| Putih | `#FFFFFF` | 255, 255, 255 | versi terbalik (latar gelap/biru) |

CMYK/Pantone belum ditetapkan. Perlu dicek oleh percetakan bila akan dicetak offset.

Kontras: Biru pada putih ≈ 5,7:1, Tinta pada putih ≈ 16,7:1. Jingga pada putih hanya ≈ 3,0:1, jadi **bukan** warna teks.

## 2. Pilih versi yang mana

| Situasi | Berkas (`svg/`) |
|---|---|
| Latar terang, ukuran normal | `parfumku-horizontal.svg` atau `parfumku-stacked.svg` |
| Latar gelap atau biru | `parfumku-horizontal-reversed.svg`, `parfumku-stacked-reversed.svg` |
| Hanya simbol | `parfumku-symbol.svg` (terang) / `parfumku-symbol-reversed.svg` (gelap) |
| **Di bawah 48 px** (favicon, ikon kecil) | `parfumku-symbol-small.svg` / `parfumku-symbol-reversed-small.svg` (kelopak lebih besar) |
| Satu warna (stempel, fax, emboss, cetak hitam-putih) | `*-black.svg`, `*-white.svg`, `*-mono-1f5fd6.svg` |
| Hanya tulisan | `parfumku-wordmark*.svg` |

Pada versi satu warna, kelopak "hari ini" menjadi lensa kecil berbingkai di dalam jendelanya, jadi pembedanya tidak hilang.

## 3. Ruang bebas dan ukuran minimum

- **Ruang bebas:** sekelilingnya kosong selebar **tutup botol** (≈ 1/3 lebar simbol). Tidak ada teks atau gambar lain di zona ini.
- **Ukuran minimum:** simbol 16 px (layar) / 6 mm (cetak) memakai versi `small`. Lockup horizontal minimal lebar 90 px / 25 mm. Lockup vertikal minimal lebar 64 px / 18 mm.
- Simbol dan tulisan selalu dipakai sebagai satu kesatuan dari berkas yang disediakan. Jangan disusun ulang sendiri.

## 4. Jangan

- Mengubah warna kelopak jingga menjadi biru, atau mewarnai kelopak lain jingga.
- Memutar, memiringkan, meregangkan, atau memberi bayangan, gradasi, atau outline.
- Memakai versi berwarna di atas foto ramai. Pakai versi putih/hitam.
- Memakai biru pada latar biru atau gelap. Pakai versi `reversed`.
- Mengganti huruf tulisan. Tulisan adalah Onest Bold yang sudah diubah jadi kurva (tracking −1).

## 5. Tipografi

Tulisan logo: **Onest Bold** (font yang sudah ada di `assets/fonts/Onest-Bold.ttf`; lisensi OFL ada di `assets/fonts/OFL-Onest.txt`), sudah berupa path, jadi tidak perlu font terpasang. Teks pendamping di aplikasi mengikuti design system yang berlaku.

## 6. Ikon aplikasi

`app-icon/`
- `android/`: `mipmap-*` (ikon lama + bulat + foreground adaptif + monokrom Android 13), `mipmap-anydpi-v26/*.xml`, `values/ic_launcher_background.xml` (`#1F5FD6`). Salin isinya ke `android/app/src/main/res/`.
- `web/`: `Icon-192/512`, `Icon-maskable-192/512`, `apple-touch-icon`, `favicon.png/.ico/.svg`. Nama sama dengan `web/icons/` di proyek.
- `store/`: `ios-app-store-1024.png` (tanpa transparansi), `google-play-512.png`, `app-icon.svg`.

Ikon ≤ 96 px memakai potongan `small`. Foreground adaptif menjaga simbol di dalam zona aman 66/108 dp.

## 7. Uji yang sudah dilakukan

- Audit SVG: simbol 100/100, lockup 98/100, vertikal 90/100. Peringatan hanya satu sudut huruf (dari font, wajar).
- Dirender dan dilihat langsung: 16/32/64 px (versi small), satu warna, terbalik di latar Tinta dan Biru, ikon Android bulat dan persegi.
- Belum diuji: cermin/putar 180°, uji rak terhadap merek pesaing.

## 8. Yang belum dan perlu Anda ketahui

- Belum ada pencarian merek dagang. Sebelum memakai untuk komersial, cek database merek (DJKI) dan pencarian gambar terbalik.
- Belum ada versi CMYK/Pantone dan PDF/EPS/AI (hanya SVG dan PNG).
- Ikon sudah dipasang ke `android/app/src/main/res/` dan `web/` (warna tema PWA juga diganti ke `#1F5FD6`). Folder ini tetap menjadi sumbernya.
