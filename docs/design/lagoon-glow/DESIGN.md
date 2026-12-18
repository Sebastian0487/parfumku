# Lagoon Glow

**Lagoon Glow Design System (LGDS)**. Design system playful berbahan kaca, gradien, dan cahaya berwarna, dengan palet teal, tangerine, dan berry di atas krem persik.

> Satu kalimat untuk mengenalinya: kartu bergradien teal, hijau daun, tangerine, dan berry di atas latar krem persik, dengan bayangan berpendar sewarna benda, benda 3D glossy, navigasi pil yang melayang, dan satu benda utama di dalam panggung lengkung.

Nama resmi: **Lagoon Glow** (singkatan **LGDS**). Gaya dalam bahasa umum: *playful glass-and-glow UI*, *gradient glow cards*, *floating pill navigation*, *product-in-glass arch stage*.

Dibuat pertama kali untuk aplikasi **Parfumku** (Flutter, katalog dan koleksi parfum), Desember 2026. Dirancang agar bisa dipakai ulang untuk aplikasi lain yang punya satu benda utama untuk dipamerkan.

---

## Cara mengenali desain ini (untuk AI dan orang lain)

Jika sebuah layar memenuhi sebagian besar daftar ini, itu Lagoon Glow:

1. Latar layar krem persik `bg` (#FFF6EC), bukan putih dan bukan abu.
2. Kartu bergradien teal (`g-brand`), hijau daun (`g-leaf`), tangerine (`g-tangerine`), atau berry (`g-berry`), radius 22 sampai 30px.
3. Bayangan kartu **berwarna sama dengan kartunya** dan menyebar lebar (glow), tidak pernah abu atau hitam.
4. Navigasi bawah berupa pil putih **melayang** dengan jarak 18px dari tepi. Tab aktif berupa lingkaran bergradien yang berpendar.
5. Bentuk 3D glossy (bola, pil, botol) sebagai ilustrasi, bukan foto dan bukan ikon datar.
6. Satu benda utama ditaruh di **panggung lengkung** berwarna, dengan lantai dan pantulan.
7. Judul dan angka besar memakai Syne 700 (lebar, berkarakter), semua teks lain Onest 400 sampai 700.
8. Bahasa Indonesia santai, kalimat pendek, tanpa emoji di antarmuka.

> **Revisi palet 2026-12-18:** warna di aplikasi kini biru (brand #1F5FD6, latar #F3F7FD, ink #0F1E33, aksen oranye `tangerine` tetap). Nilai warna di bawah dan di `tokens.json` adalah palet teal asal; sumber yang berlaku adalah `lib/core/theme/app_tokens.dart`.
>
> **Revisi 2026-12-18 (permintaan pemilik, berlaku di aplikasi Parfumku):** glow dan bayangan berwarna di kartu, tombol, chip, kolom cari, dan navigasi dihapus karena terbaca seperti bawaan AI. Bayangan hanya dipakai di sekitar benda utama (glow panggung, lantai, pantulan, lencana persen). Pemisah kartu putih dari latar memakai garis rambut `line` 1px. Bagian "Bayangan" dan token `glow-*` di bawah dan di `tokens.json` adalah desain asal dan tidak dipakai di kode.

## Prinsip

1. **Benda utama adalah bintangnya.** Satu layar, satu benda. Warna panggung mengikuti warna benda itu, bukan sebaliknya.
2. **Cahaya, bukan garis.** Pemisah dan kedalaman datang dari bayangan berwarna dan perbedaan warna latar. Garis tipis `line` hanya dipakai jika terpaksa.
3. **Bulat dan lembut.** Semua sudut besar. Tombol dan chip berbentuk pil penuh.
4. **Gerak mengikuti data.** Cairan naik dan turun sesuai sisa, gelombang terus bergerak. Gerak punya arti, bukan hiasan.
5. **Sedikit warna kuat, banyak ruang tenang.** Satu layar paling banyak dua gradien jenuh sekaligus. Sisanya `bg`, `surface`, dan `ink`.

## Fondasi visual

**Warna.** Pakai komposisi 60/30/10: `bg` dan `surface` sekitar 60 persen, `ink` dan `ink-muted` sekitar 30 persen, gradien jenuh 10 persen. Teal (`brand`) adalah warna merek. Hijau daun (`leaf`) untuk banner dan tab aktif. Tangerine untuk aksi utama yang harus bergairah (semprot). Berry dan pink untuk kategori romantis. Warna cairan datang dari data (`liquid-*`), bukan dari tema.

**Gradien.** Diagonal 135 derajat, dua warna dari keluarga yang sama (terang ke gelap). Pengecualian: panggung lengkung yang vertikal dan tiga warna (`g-stage`). Jangan campur dua keluarga dalam satu kartu kecuali panggung.

**Bayangan.** Pilih token glow yang sewarna kartu: `glow-brand`, `glow-leaf`, `glow-tangerine`, `glow-berry`. Elemen putih memakai `shadow-soft`. Jangan pernah `rgba(0, 0, 0,..)`.

**Bentuk.** `radius-lg` (22) untuk kartu list, `radius-xl` (28) untuk hero dan tile, `radius-pill` untuk semua kontrol. Panggung lengkung: sudut atas setengah lebar, sudut bawah `radius-xl`.

**Spasi.** Skala 4, 8, 12, 16, 20, 24, 32. Margin layar `gutter` 18px. Celah antar kartu 12 sampai 16px. Jangan memakai angka di luar skala kecuali `gutter`.

**Tata letak.** Satu kolom, scroll vertikal. Urutan: header (avatar, sapaan, tombol ikon), benda utama, bagian berjudul dengan tautan "Lihat semua", daftar kartu. Navigasi melayang di dasar, tombol aksi utama bulat di tengahnya.

**Kaca.** Isi `glass-fill`, tepi `glass-edge` 1,6 sampai 2,2px, kilap putih vertikal di kiri, gelembung kecil. Dipakai untuk botol, chip di atas panggung, dan tombol geser.

**Ilustrasi.** Bentuk 3D glossy buatan sendiri: bola, pil, botol, dengan gradien dan kilap. Tidak ada foto orang, tidak ada ilustrasi garis tipis. Foto latar aroma boleh di dalam panggung dengan memudar ke warna bawah.

## Ikon

Ikon garis, kanvas 24px, tebal 2px, ujung bulat, warna `ink`. Aktif: ikon putih di dalam lingkaran bergradien berpendar 50px. Tombol ikon: lingkaran putih 42px dengan `shadow-soft`. Jangan memakai emoji sebagai ikon atau penanda bagian.

## Gerak

| Gerak | Token | Catatan |
| --- | --- | --- |
| Tekan tombol | `dur-micro` 120ms | turun 2 sampai 4px, bayangan mengecil |
| Pindah tab | `dur-nav` 220ms | lingkaran aktif bergeser |
| Level cairan berubah | `dur-liquid` 700ms | easeOutCubic |
| Warna panggung berganti | `dur-liquid` 700ms | mengikuti warna cairan |
| Gelombang permukaan | `dur-wave` 2600ms | berulang, amplitudo kecil (sekitar 6px pada botol 310px) |

Jika sistem meminta kurangi animasi: matikan gelombang dan pakai durasi 0.

## Nada tulisan

Bahasa Indonesia sehari-hari, ramah, kalimat pendek. Huruf kapital hanya di awal kalimat dan nama. Tombol memakai kata kerja ("Semprot sekarang", "Isi ulang"). Angka dan satuan dirapatkan ("58 ml", "68%", "±6 bulan"). Hindari seruan berlebihan dan emoji.

## Komponen

Setiap komponen punya panduan dan pratinjau langsung di folder `components/`.

| Komponen | Fungsi |
| --- | --- |
| **Button** | Tombol utama gradien, glossy putih, sekunder lembut, tombol ikon bulat |
| **Chip** | Pilihan cepat dan filter berbentuk pil |
| **SearchField** | Kolom cari berbentuk pil |
| **Card** | Kartu progres, tile kategori bergradien, list tile |
| **HeroBanner** | Banner gradien dengan benda 3D dan satu aksi |
| **FloatingNav** | Navigasi pil melayang dengan tombol aksi bulat di tengah |
| **BottleStage** | Tanda khas: benda utama di dalam panggung lengkung dengan isi yang bergerak |

## Tanda khas: panggung benda utama

Elemen paling dikenali dari Lagoon Glow adalah **panggung lengkung**: bingkai berbentuk lengkungan (sudut atas setengah lebar) berisi benda utama di atas lantai bergaris tipis dengan pantulan. Di Parfumku bendanya botol parfum dari kaca dengan cairan yang bergerak. Untuk aplikasi lain, ganti botol dengan benda utamanya (sepatu, cangkir, tanaman, dll.) dan pertahankan:

- panggung lengkung bergradien vertikal, warna atas mengikuti warna benda
- benda berdiri di atas lantai (garis `glass-edge` 1,2px) dan punya pantulan memudar
- badge level melayang dengan garis putus-putus yang menunjuk bagian penting benda
- chip kaca di puncak lengkung untuk informasi waktu atau status
- indikator halaman berupa pil memanjang dan dua titik, tombol geser bulat di kanan

## Aksesibilitas

Angka di bawah dihitung (rumus WCAG, tema terang). Teks isi minimal 4,5:1; teks besar (24px, atau 18,66px tebal) minimal 3:1.

| Pasangan | Rasio | Boleh untuk |
| --- | --- | --- |
| `ink` di `bg` | 15,6:1 | semua teks |
| `ink-muted` di `bg` / `surface` | 5,3:1 / 5,7:1 | teks sekunder |
| `ink-faint` di `bg` | 3,0:1 | dekorasi saja |
| `brand-deep` di `bg` | 6,7:1 | tautan, label aktif |
| `brand` di `bg` | 4,5:1 | ikon, bentuk, dan teks tebal. Teks kecil pakai `brand-deep` |
| `warning` di `bg` | 5,1:1 | teks |
| `tangerine-deep` di `bg` | 4,6:1 | teks error |
| putih di `brand` | 4,8:1 | semua teks |
| putih di `brand-deep`, `leaf-deep`, `tangerine-deep`, `berry-deep` | 7,1 / 5,4 / 4,9 / 5,2:1 | semua teks |
| putih di `brand-light` (ujung terang `g-brand`) | 2,7:1 | tidak boleh untuk teks kecil. Pakai `ink` (6,2:1) |
| putih di `leaf`, `tangerine`, `berry` (ujung terang gradien) | 3,2 / 3,0 / 3,3:1 | teks besar saja |
| `ink` di `leaf`, `tangerine`, `berry`, `amber`, `pink` | 5,2 / 5,5 / 5,1:1 untuk tiga pertama, dan di atas 8:1 untuk `amber` dan `pink` | semua teks |
| putih di peach (atas panggung) | 1,5:1 | tidak boleh |
| `ink` di peach (atas panggung) | 11,3:1 | semua teks |

Aturan turunannya:

- Di atas gradien terang (`g-leaf`, `g-tangerine`, `g-berry`), label kecil putih tidak lolos. Pakai judul 20px/700 putih, atau taruh teks kecil di chip putih bertulisan `ink`, atau pakai `ink` langsung.
- Di panggung lengkung, teks di bagian atas (peach) memakai `ink`. Putih hanya di bagian bawah (teal).
- Mockup di Figma boleh memakai label kecil putih di tile dan banner. Untuk implementasi, ikuti aturan ini, bukan mockup.
- Warna bukan satu-satunya penanda: stok rendah juga diberi teks dan chip.
- Target sentuh minimum 44px.
- Fokus papan ketik atau keyboard: cincin 2px `brand-deep` dengan celah 2px.
- Hormati pengaturan kurangi animasi.

## Yang tidak dilakukan

- Bayangan hitam atau abu.
- Kartu putih dengan garis tepi tebal, atau garis penanda di sisi kiri kartu.
- Gradien teal-hijau pada latar putih sebagai hiasan hero tanpa benda utama.
- Lebih dari dua gradien jenuh dalam satu layar.
- Emoji sebagai ikon atau penanda bagian.
- Warna cairan diganti agar cocok dengan tema. Warna cairan adalah data.
- Sudut tajam. Radius terkecil di sistem ini 8px.

## Memakai di Flutter

Pemetaan ke `ThemeData` Parfumku (nama token Dart sudah ada di `lib/core/theme/app_tokens.dart`):

```dart
// Warna
static const Color bg = Color(0xFFFFF6EC);
static const Color surface = Color(0xFFFFFFFF);
static const Color ink = Color(0xFF2B1A12);
static const Color inkMuted = Color(0xFF7A6252);
static const Color brand = Color(0xFF0B8074);
static const Color brandDeep = Color(0xFF07635B);
static const Color leaf = Color(0xFF3FA34D);
static const Color tangerine = Color(0xFFF26B21);

// Gradien dan glow
static const gBrand = LinearGradient(
  begin: Alignment.topLeft, end: Alignment.bottomRight,
  colors: [Color(0xFF1FB09E), Color(0xFF07635B)],
);
static const glowBrand = [
  BoxShadow(color: Color(0x660B8074), offset: Offset(0, 12), blurRadius: 20),
];

// Bentuk
static const double radiusLg = 22, radiusXl = 28; // pill = 999
static const double gutter = 18;
```

Font: tambahkan `Onest` (400, 500, 600, 700) dan `Syne` (700) ke `pubspec.yaml`. Pakai Syne hanya untuk teks 24px ke atas (judul layar, nama parfum di hero, angka besar), Onest untuk sisanya; ganti `AppTokens.fontFamily` ke Onest dan tambah `AppTokens.displayFamily` untuk Syne. Kartu memakai `Container` dengan `DecoratedBox` (gradien + `boxShadow`), bukan `Card` Material berelevasi. Navigasi memakai `Stack` dengan pil `Positioned` di atas isi, bukan `BottomAppBar`.

## Memakai di web atau aplikasi lain

Ambil `tokens.json` sebagai sumber tunggal. Buat variabel CSS per token (`--brand`, `--g-brand`, `--glow-brand`, `--radius-lg`, `--space-4`) dan jadikan gaya komponen hanya dari variabel itu. Untuk tema gelap, gunakan kolom `dark` (usulan, belum ada layar yang diuji).

## Perintah untuk AI lain

Tempel ini ke AI mana pun yang akan membuat aplikasi dengan gaya ini:

> Rancang antarmuka dengan **Lagoon Glow Design System (LGDS)**. Latar `bg` #FFF6EC. Font Syne 700 untuk judul 24px ke atas dan Onest untuk teks lain. Kartu bergradien teal, hijau daun, tangerine, atau berry (135 derajat) dengan bayangan berpendar sewarna kartu. Navigasi bawah pil putih melayang dengan lingkaran aktif bergradien. Satu benda utama per layar di panggung lengkung berwarna dengan lantai dan pantulan. Radius 22 sampai 28px, tombol dan chip pil penuh. Margin layar 18px. Tanpa emoji, tanpa bayangan hitam, tanpa garis tebal. Nada bahasa santai. Ikuti `tokens.json` dan panduan komponen di folder ini.

## Sumber dan riwayat

- Papan design system: berkas Figma `docs/design/lagoon-glow/lagoon-glow.figcraft` (pratinjau `lgds-1-fondasi.png`, `lgds-2-komponen.png`, `lgds-3-pola.png`), bingkai "LGDS / 1 Fondasi" (warna, gradien, tipografi, radius, spasi, bayangan), "LGDS / 2 Komponen", dan "LGDS / 3 Pola, gerak, aturan".
- Contoh layar di berkas yang sama: "7 Lagoon Glow Hero / Beranda", "7 Lagoon Glow Hero / Isi botol bergerak", dan "7 Lagoon Glow Hero / Latar mengikuti cairan" (pratinjau `lagoon-glow-hero.png`).
- Referensi gaya: dua mockup yang diberikan pengguna (aplikasi kursus ber-gradien dan aplikasi asuransi dengan navigasi melayang). Palet diganti pada Desember 2026 dari violet-biru ke teal-tangerine-berry agar tidak terbaca sebagai gradien ungu-biru bawaan AI.
- Gerak dan token durasi diambil dari kode Parfumku (`lib/core/theme/app_tokens.dart`, `lib/features/bottle/ui/bottle_painter.dart`).
- v1 (Desember 2026): sistem pertama dengan nama Violet Glow (arsip di `docs/design/violet-glow/`). Tema gelap masih usulan.
- v2 (9 Desember 2026): diganti nama jadi Lagoon Glow. Struktur, komponen, dan gaya tetap sama; yang berubah hanya palet (violet-biru menjadi teal, hijau daun, tangerine, berry di atas krem persik, ink cokelat) dan font (Poppins menjadi Onest dengan Syne untuk judul). Alasan: gradien ungu-biru dengan glow adalah tampilan bawaan AI.
