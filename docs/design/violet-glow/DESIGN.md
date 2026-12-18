# Violet Glow

**Violet Glow Design System (VGDS)**. Design system playful berbahan kaca, gradien, dan cahaya berwarna.

> Satu kalimat untuk mengenalinya: kartu bergradien ungu dan biru dengan bayangan berpendar sewarna benda, benda 3D glossy, navigasi pil yang melayang, dan satu benda utama di dalam panggung lengkung.

Nama resmi: **Violet Glow** (singkatan **VGDS**). Gaya dalam bahasa umum: *playful glass-and-glow UI*, *gradient glow cards*, *floating pill navigation*, *product-in-glass arch stage*.

Dibuat pertama kali untuk aplikasi **Parfumku** (Flutter, katalog dan koleksi parfum), Desember 2026. Dirancang agar bisa dipakai ulang untuk aplikasi lain yang punya satu benda utama untuk dipamerkan.

---

## Cara mengenali desain ini (untuk AI dan orang lain)

Jika sebuah layar memenuhi sebagian besar daftar ini, itu Violet Glow:

1. Latar layar ungu sangat muda `bg` (#F5F4FF), bukan putih dan bukan krem.
2. Kartu bergradien violet (`g-brand`), biru (`g-sky`), coral (`g-coral`), atau magenta (`g-magenta`), radius 22 sampai 30px.
3. Bayangan kartu **berwarna sama dengan kartunya** dan menyebar lebar (glow), tidak pernah abu atau hitam.
4. Navigasi bawah berupa pil putih **melayang** dengan jarak 18px dari tepi. Tab aktif berupa lingkaran bergradien yang berpendar.
5. Bentuk 3D glossy (bola, pil, botol) sebagai ilustrasi, bukan foto dan bukan ikon datar.
6. Satu benda utama ditaruh di **panggung lengkung** berwarna, dengan lantai dan pantulan.
7. Font Poppins, tebal untuk judul (700) dan sedang untuk isi (400 sampai 500).
8. Bahasa Indonesia santai, kalimat pendek, tanpa emoji di antarmuka.

## Prinsip

1. **Benda utama adalah bintangnya.** Satu layar, satu benda. Warna panggung mengikuti warna benda itu, bukan sebaliknya.
2. **Cahaya, bukan garis.** Pemisah dan kedalaman datang dari bayangan berwarna dan perbedaan warna latar. Garis tipis `line` hanya dipakai jika terpaksa.
3. **Bulat dan lembut.** Semua sudut besar. Tombol dan chip berbentuk pil penuh.
4. **Gerak mengikuti data.** Cairan naik dan turun sesuai sisa, gelombang terus bergerak. Gerak punya arti, bukan hiasan.
5. **Sedikit warna kuat, banyak ruang tenang.** Satu layar paling banyak dua gradien jenuh sekaligus. Sisanya `bg`, `surface`, dan `ink`.

## Fondasi visual

**Warna.** Pakai komposisi 60/30/10: `bg` dan `surface` sekitar 60 persen, `ink` dan `ink-muted` sekitar 30 persen, gradien jenuh 10 persen. Violet (`brand`) adalah warna merek. Biru (`sky`) untuk banner dan tab aktif. Coral untuk aksi utama yang harus bergairah (semprot). Magenta dan pink untuk kategori romantis. Warna cairan datang dari data (`liquid-*`), bukan dari tema.

**Gradien.** Diagonal 135 derajat, dua warna dari keluarga yang sama (terang ke gelap). Pengecualian: panggung lengkung yang vertikal dan tiga warna (`g-stage`). Jangan campur dua keluarga dalam satu kartu kecuali panggung.

**Bayangan.** Pilih token glow yang sewarna kartu: `glow-brand`, `glow-sky`, `glow-coral`, `glow-magenta`. Elemen putih memakai `shadow-soft`. Jangan pernah `rgba(0,0,0,..)`.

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

Elemen paling dikenali dari Violet Glow adalah **panggung lengkung**: bingkai berbentuk lengkungan (sudut atas setengah lebar) berisi benda utama di atas lantai bergaris tipis dengan pantulan. Di Parfumku bendanya botol parfum dari kaca dengan cairan yang bergerak. Untuk aplikasi lain, ganti botol dengan benda utamanya (sepatu, cangkir, tanaman, dll.) dan pertahankan:

- panggung lengkung bergradien vertikal, warna atas mengikuti warna benda
- benda berdiri di atas lantai (garis `glass-edge` 1,2px) dan punya pantulan memudar
- badge level melayang dengan garis putus-putus yang menunjuk bagian penting benda
- chip kaca di puncak lengkung untuk informasi waktu atau status
- indikator halaman berupa pil memanjang dan dua titik, tombol geser bulat di kanan

## Aksesibilitas

Angka di bawah dihitung (rumus WCAG, tema terang). Teks isi minimal 4,5:1; teks besar (24px, atau 18,66px tebal) minimal 3:1.

| Pasangan | Rasio | Boleh untuk |
| --- | --- | --- |
| `ink` di `bg` | 15,4:1 | semua teks |
| `ink-muted` di `bg` / `surface` | 4,6:1 / 5,0:1 | teks sekunder |
| `ink-faint` di `bg` | 3,0:1 | dekorasi saja |
| `brand-deep` di `bg` | 6,0:1 | tautan, label aktif |
| `brand` di `bg` | 4,2:1 | bentuk dan ikon, bukan teks kecil |
| `warning` di `bg` | 4,6:1 | teks |
| `coral-deep` di `bg` | 4,7:1 | teks error |
| putih di `brand` | 4,5:1 | semua teks |
| putih di `brand-deep`, `sky-deep`, `coral-deep`, `magenta-deep` | 6,5 / 5,7 / 5,1 / 4,6:1 | semua teks |
| putih di `brand-light` (ujung terang `g-brand`) | 3,8:1 | teks besar saja |
| putih di `sky`, `coral`, `magenta` (ujung terang gradien) | 3,4 / 3,4 / 3,1:1 | teks besar saja |
| `ink` di `sky`, `coral`, `magenta`, `amber`, `pink` | 4,9 / 5,0 / 5,4 / 9,4 / 8,1:1 | semua teks |
| putih di peach (atas panggung) | 1,5:1 | tidak boleh |
| `ink` di peach (atas panggung) | 11,3:1 | semua teks |

Aturan turunannya:

- Di atas gradien terang (`g-sky`, `g-coral`, `g-magenta`), label kecil putih tidak lolos. Pakai judul 20px/700 putih, atau taruh teks kecil di chip putih bertulisan `ink`, atau pakai `ink` langsung.
- Di panggung lengkung, teks di bagian atas (peach) memakai `ink`. Putih hanya di bagian bawah (ungu).
- Mockup awal di Figma (bingkai "5 Violet Glow") masih memakai label kecil putih di tile dan banner. Untuk implementasi, ikuti aturan ini, bukan mockup.
- Warna bukan satu-satunya penanda: stok rendah juga diberi teks dan chip.
- Target sentuh minimum 44px.
- Fokus papan ketik atau keyboard: cincin 2px `brand-deep` dengan celah 2px.
- Hormati pengaturan kurangi animasi.

## Yang tidak dilakukan

- Bayangan hitam atau abu.
- Kartu putih dengan garis tepi tebal, atau garis penanda di sisi kiri kartu.
- Gradien biru-ungu pada latar putih sebagai hiasan hero tanpa benda utama.
- Lebih dari dua gradien jenuh dalam satu layar.
- Emoji sebagai ikon atau penanda bagian.
- Warna cairan diganti agar cocok dengan tema. Warna cairan adalah data.
- Sudut tajam. Radius terkecil di sistem ini 8px.

## Memakai di Flutter

Pemetaan ke `ThemeData` Parfumku (nama token Dart sudah ada di `lib/core/theme/app_tokens.dart`):

```dart
// Warna
static const Color bg = Color(0xFFF5F4FF);
static const Color surface = Color(0xFFFFFFFF);
static const Color ink = Color(0xFF1B1840);
static const Color inkMuted = Color(0xFF6E6B92);
static const Color brand = Color(0xFF7B5CF0);
static const Color brandDeep = Color(0xFF5A3FE0);
static const Color sky = Color(0xFF4A8BEA);
static const Color coral = Color(0xFFE8605A);

// Gradien dan glow
static const gBrand = LinearGradient(
  begin: Alignment.topLeft, end: Alignment.bottomRight,
  colors: [Color(0xFF8A6CF5), Color(0xFF5A3FE0)],
);
static const glowBrand = [
  BoxShadow(color: Color(0x667B5CF0), offset: Offset(0, 12), blurRadius: 20),
];

// Bentuk
static const double radiusLg = 22, radiusXl = 28; // pill = 999
static const double gutter = 18;
```

Font: tambahkan `Poppins` (400, 500, 600, 700) ke `pubspec.yaml`, ganti `AppTokens.fontFamily`. Kartu memakai `Container` dengan `DecoratedBox` (gradien + `boxShadow`), bukan `Card` Material berelevasi. Navigasi memakai `Stack` dengan pil `Positioned` di atas isi, bukan `BottomAppBar`.

## Memakai di web atau aplikasi lain

Ambil `tokens.json` sebagai sumber tunggal. Buat variabel CSS per token (`--brand`, `--g-brand`, `--glow-brand`, `--radius-lg`, `--space-4`) dan jadikan gaya komponen hanya dari variabel itu. Untuk tema gelap, gunakan kolom `dark` (usulan, belum ada layar yang diuji).

## Perintah untuk AI lain

Tempel ini ke AI mana pun yang akan membuat aplikasi dengan gaya ini:

> Rancang antarmuka dengan **Violet Glow Design System (VGDS)**. Latar `bg` #F5F4FF. Font Poppins. Kartu bergradien violet, biru, coral, atau magenta (135 derajat) dengan bayangan berpendar sewarna kartu. Navigasi bawah pil putih melayang dengan lingkaran aktif bergradien. Satu benda utama per layar di panggung lengkung berwarna dengan lantai dan pantulan. Radius 22 sampai 28px, tombol dan chip pil penuh. Margin layar 18px. Tanpa emoji, tanpa bayangan hitam, tanpa garis tebal. Nada bahasa santai. Ikuti `tokens.json` dan panduan komponen di folder ini.

## Sumber dan riwayat

- Papan design system: berkas Figma `docs/design/redesign-options/redesign-options.figcraft`, bingkai "VGDS / 1 Fondasi" (warna, gradien, tipografi, radius, spasi, bayangan), "VGDS / 2 Komponen", dan "VGDS / 3 Pola, gerak, aturan".
- Contoh layar: bingkai "5 Violet Glow / Beranda", "5 Violet Glow / Detail", "7 Violet Glow Hero / Beranda", "7 Violet Glow Hero / Isi botol bergerak", dan "7 Violet Glow Hero / Latar mengikuti cairan" (label kecil putih di bingkai 5 belum mengikuti aturan kontras di atas).
- Referensi gaya: dua mockup yang diberikan pengguna (aplikasi kursus ber-gradien violet-biru dan aplikasi asuransi dengan navigasi melayang).
- Gerak dan token durasi diambil dari kode Parfumku (`lib/core/theme/app_tokens.dart`, `lib/features/bottle/ui/bottle_painter.dart`).
- v1 (Desember 2026): sistem pertama. Tema gelap masih usulan.
