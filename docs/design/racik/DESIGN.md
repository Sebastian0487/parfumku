# Racik

**Racik Design System (RDS)**. Pengganti Violet Glow untuk Parfumku. Antarmuka netral, tenang, dan tegas. Satu-satunya warna ramai di layar adalah isi botol, karena itu data.

> Satu kalimat untuk mengenalinya: kertas abu hangat, teks dan garis tipis berwarna tinta, satu blok merah stempel untuk aksi utama, dan satu botol bergaris datar di panggung lengkung yang tint-nya mengikuti warna cairan.

"Racik" dari *meracik* (mencampur parfum). Dibuat Desember 2026 dari papan `racik.figcraft` (bingkai "RACIK / 1 Fondasi", "2 Komponen", "3 Layar acuan"). Belum ada kode Flutter yang diubah.

## Kenapa mengganti Violet Glow

Violet Glow rapi tetapi terbaca seperti keluaran AI: gradien ungu-biru, bayangan berpendar, bentuk 3D glossy, semua kontrol berbentuk pil, Poppins. Itu paket default yang sama di ribuan aplikasi. Racik membuang semuanya dan hanya mempertahankan dua hal yang punya fungsi: panggung lengkung berisi botol, dan cairan yang bergerak sesuai sisa.

| Violet Glow | Racik |
| --- | --- |
| Gradien violet, biru, coral, magenta | Netral hangat, satu aksen datar, warna ramai hanya dari cairan |
| Bayangan berpendar sewarna kartu | Tanpa bayangan. Kedalaman dari garis tipis 1px |
| Bola, pil, botol 3D glossy | Botol bergaris datar, cairan sebagai data |
| Semua kontrol pil, navigasi melayang | Sudut 4 dan 8, navigasi rata di dasar. Lengkung hanya untuk panggung |
| Poppins | Onest, ditambah JetBrains Mono untuk data |

## Cara mengenali desain ini

1. Latar `paper` (#EEEDE8), abu hangat. Bukan putih, bukan ungu.
2. Tidak ada gradien dan tidak ada bayangan. Pemisah adalah garis `rule` 1px.
3. Daftar berupa baris yang dipisah garis, bukan tumpukan kartu.
4. Angka, satuan, dan label teknis memakai JetBrains Mono kapital. Teks lain Onest.
5. Satu blok `stamp` (merah stempel) per layar, untuk aksi utama.
6. Botol bergaris ink 2px dengan tutup ink solid, di dalam lengkung bertint datar.
7. Skala ukur di samping botol, seperti gelas takar.
8. Bahasa Indonesia sehari-hari, tanpa emoji.

## Prinsip

1. **Warna adalah data.** UI hanya netral dan satu aksen. Warna lain hanya muncul sebagai isi botol dan tint panggung.
2. **Garis, bukan cahaya.** Hierarki dari garis 1px, jarak, dan ukuran huruf. Tidak ada pendar.
3. **Satu botol, satu layar.** Panggung lengkung adalah satu-satunya bentuk melengkung besar.
4. **Angka dibaca, bukan dihias.** Data memakai mono dan satuan yang rapat ("58 ML", "±6 bulan").
5. **Gerak punya arti.** Cairan naik turun sesuai sisa, permukaan bergelombang pelan. Tidak ada gerak dekoratif lain.

## Warna

| Token | Hex | Pakai untuk |
| --- | --- | --- |
| `paper` | #EEEDE8 | Latar layar |
| `sheet` | #F8F7F4 | Kartu, input, sheet, navigasi |
| `ink` | #1A1A18 | Teks utama, garis tegas, tombol utama |
| `ink-2` | #5E5C56 | Teks sekunder, placeholder, ikon nonaktif (5,7:1 di `paper`) |
| `ink-3` | #8A877F | Dekorasi saja: tanda skala. Bukan teks |
| `rule` | #CFCCC3 | Garis tipis 1px |
| `stamp` | #B83A26 | Aksi utama dan peringatan. Satu aksen (4,9:1 di `paper`, putih di atasnya 5,7:1) |

Komposisi sekitar 80% `paper` dan `sheet`, 15% `ink`, 5% sisanya (stamp dan cairan). Tidak ada hitam murni.

**Warna cairan (data, bukan tema):** `ambar` #D99A2B, `jingga` #E08A3C, `mawar` #CF6F86, `iris` #8F78B5, `akuatik` #6B8FB5, `herbal` #7FA06B, `oud` #7A4B32, `bening` #D5E0E2. Tint panggung adalah warna cairan pada opasitas 20% di atas `paper`. Jangan disesuaikan dengan tema.

## Tipografi

Onest untuk semua teks. JetBrains Mono hanya untuk data.

| Gaya | Font | Ukuran/baris | Catatan |
| --- | --- | --- | --- |
| Display | Onest 600 | 34/38 | tracking -2% |
| Title | Onest 600 | 22/28 | tracking -1% |
| Heading | Onest 500 | 17/24 | |
| Body | Onest 400 | 15/22 | maksimal sekitar 65 karakter per baris |
| Caption | Onest 400 | 13/18 | warna `ink-2` |
| Data | JetBrains Mono 500 | 12/16 | kapital, tracking +6% |

Ukuran terkecil 12px. Hierarki dari bobot dan warna, bukan hanya ukuran.

## Bentuk dan jarak

- Radius: 4 untuk kontrol dan chip, 8 untuk kartu dan sheet. Lengkung penuh (setengah lebar) hanya untuk panggung. Tidak ada pil.
- Garis: 1px `rule`. Fokus input: 2px `ink`. Garis botol: 2px `ink`.
- Skala jarak: 4, 8, 12, 16, 24, 32. Margin layar 20. Jarak antar bagian 32.
- Tanpa bayangan di mana pun.

## Komponen

| Komponen | Bentuk |
| --- | --- |
| **Button** | Tinggi 48 (52 penuh lebar, 40 di dalam kartu). Utama: isi `ink`, teks `sheet`. Aksen: isi `stamp`, teks putih, satu per layar. Sekunder: garis `ink` 1px. Teks: garis bawah. Nonaktif: isi #DEDBD3, teks `ink-3`. Ditekan: geser 1px ke bawah, lebih gelap. |
| **Chip** | Tinggi 36, radius 4. Aktif: isi `ink`. Tidak aktif: garis `ink` 1px. |
| **Tag** | Mono 12 kapital, garis 1px. Peringatan memakai `stamp` plus kata ("STOK RENDAH"), jadi tidak bergantung pada warna saja. |
| **Progress** | Garis 2px `rule` dengan isi `ink`, tanda ukur 1px di bawahnya tiap 10%. |
| **Field** | Label di atas (13/500). Isi `sheet`, garis `rule`, tinggi 48. Fokus: garis `ink` 2px, tanpa cincin berwarna. |
| **ListRow** | Tinggi 80, dipisah garis `rule`. Thumbnail botol mini 56x60, nama (16/500), merek mono, kanan sisa ml mono dan perkiraan habis. |
| **Card** | Isi `sheet`, garis `rule`, radius 8. Dipakai hanya untuk satu sorotan (parfum hari ini), bukan untuk tiap baris. |
| **Tile** | 262x96, radius 8. Aktif: isi `ink`, teks `sheet`. |
| **BottomNav** | Rata di dasar, tinggi 80, garis `rule` di atas. Empat tab plus tombol tengah `stamp` 52px radius 4. Tab aktif: ikon dan label `ink`, garis `ink` 2px di atas tab. |
| **BottleStage** | Lihat di bawah. |

## Tanda khas: panggung botol

- Lengkung (sudut atas setengah lebar) dengan isi datar: warna cairan pada opasitas 20%.
- Lantai berupa garis `ink` 1px. Tidak ada pantulan dan tidak ada kilap.
- Botol: badan garis `ink` 2px radius 8, leher dan tutup `ink` solid. Cairan datar, permukaan bergelombang (amplitudo sekitar 3px pada botol 150px) yang bergerak pelan.
- Skala ukur di kanan botol: tanda tiap 10%, panjang di 0, 50, 100. Garis `ink` 2px menunjuk level sekarang dengan label mililiter.
- Data di samping (layar Beranda) atau di dalam lengkung (layar Detail): SISA, HABIS, TERAKHIR, LEVEL. Label mono kecil, nilai Onest.

## Gerak

| Gerak | Durasi | Catatan |
| --- | --- | --- |
| Tekan tombol | 120ms | geser 1px |
| Pindah tab | 200ms | garis penanda bergeser |
| Level cairan berubah | 700ms | easeOutCubic |
| Warna tint panggung berganti | 700ms | mengikuti cairan |
| Gelombang permukaan | 2600ms, berulang | satu-satunya gerak dekoratif |

Jika sistem meminta kurangi animasi: matikan gelombang dan pakai durasi 0.

## Nada tulisan

Bahasa Indonesia sehari-hari, kalimat pendek, kapital hanya di awal kalimat dan nama. Tombol memakai kata kerja ("Semprot sekarang", "Isi ulang"). Tanpa emoji. Jangan karang angka: layar contoh memakai data contoh dan harus diberi tahu begitu.

## Aksesibilitas

Dihitung dengan rumus WCAG (perkiraan, tema terang).

| Pasangan | Rasio | Boleh untuk |
| --- | --- | --- |
| `ink` di `paper` | sekitar 15:1 | semua teks |
| `ink-2` di `paper` | sekitar 5,7:1 | teks sekunder, placeholder |
| `stamp` di `paper` | sekitar 4,9:1 | teks dan garis peringatan |
| putih di `stamp` | sekitar 5,7:1 | label tombol aksen |
| `ink-3` di `paper` | sekitar 3:1 | dekorasi saja |

- Target sentuh minimum 44px. Chip 36px diberi area sentuh tambahan sampai 44.
- Peringatan selalu disertai kata atau garis, tidak warna saja.
- Fokus papan ketik: garis `ink` 2px dengan celah 2px.
- Cek kontras teks di atas tint panggung (tint dibuat terang, `ink` tetap di atas 11:1).

## Yang tidak dilakukan

- Gradien, bayangan, pendar, kilap, pantulan.
- Bentuk pil dan navigasi melayang.
- Ungu atau biru sebagai warna merek.
- Lebih dari satu aksen per layar.
- Bola dan benda 3D glossy sebagai hiasan.
- Emoji, angka karangan, kata seperti "Elevate" atau "Seamless".
- Warna cairan diganti agar cocok dengan tema.

## Memakai di Flutter

Gaya ini lebih ringan dari Violet Glow: tidak ada `BoxShadow` dan tidak ada `LinearGradient`.

```dart
static const Color paper = Color(0xFFEEEDE8);
static const Color sheet = Color(0xFFF8F7F4);
static const Color ink = Color(0xFF1A1A18);
static const Color ink2 = Color(0xFF5E5C56);
static const Color ink3 = Color(0xFF8A877F);
static const Color rule = Color(0xFFCFCCC3);
static const Color stamp = Color(0xFFB83A26);

static const double radiusSm = 4, radiusMd = 8;
static const double gutter = 20;
```

Font: tambahkan Onest (400, 500, 600) dan JetBrains Mono (400, 500) ke `pubspec.yaml`. Kartu dan baris memakai `DecoratedBox` dengan `Border`, bukan `Card` Material berelevasi. Navigasi memakai `Column` di dasar `Scaffold`, bukan `BottomAppBar` melayang. Level cairan dan gelombang tetap memakai `bottle_painter.dart`; ganti kilap dan gradien kaca dengan garis `ink` dan isi datar.

## Perintah untuk AI lain

> Rancang antarmuka dengan **Racik Design System (RDS)**. Latar `paper` #EEEDE8, kartu `sheet` #F8F7F4, teks `ink` #1A1A18, garis `rule` #CFCCC3 1px, satu aksen `stamp` #B83A26 untuk satu aksi utama per layar. Font Onest, dan JetBrains Mono kapital untuk angka dan label teknis. Tanpa gradien, tanpa bayangan, tanpa pil. Radius 4 untuk kontrol dan 8 untuk kartu. Daftar berupa baris dengan garis pemisah. Satu benda utama per layar di panggung lengkung bertint datar dari warna benda itu, dengan skala ukur di sampingnya. Warna ramai hanya boleh datang dari data benda. Tanpa emoji dan tanpa angka karangan.

## Sumber

- Papan Figma: `docs/design/racik/racik.figcraft` (pratinjau `racik-1-fondasi.png`, `racik-2-komponen.png`, `racik-3-layar.png`).
- Token: `tokens.json`.
- Pendahulu: `docs/design/violet-glow/` (dibiarkan sebagai arsip).
