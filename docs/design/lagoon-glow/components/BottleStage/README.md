Tanda khas Lagoon Glow: benda utama (botol parfum) di dalam panggung lengkung berwarna, dengan isi cairan yang bergerak.

## Anatomi

1. **Panggung lengkung**: lebar 330px, tinggi 450px (`size-stage`), sudut atas setengah lebar, sudut bawah 30px, `g-stage` vertikal, `glow-stage`. Warna atas mengikuti warna cairan, bagian bawah selalu `brand` gelap agar teks putih terbaca.
2. **Seni aroma**: bentuk lembut transparan (bola, kelopak, gelembung) putih 20 sampai 40 persen. Boleh diganti foto aroma yang memudar ke warna bawah.
3. **Botol kaca**: isi `glass-fill`, tepi `glass-edge` 2,2px, kilap putih vertikal di kiri, bayangan dalam putih. Tutup atomizer putih 90 persen dengan garis tepi `gold`.
4. **Cairan**: gradien `g-liquid-amber` (ganti dua warna sesuai `liquid-*`), tinggi = sisa dikali tinggi bagian kaca. Permukaan bergelombang, garis kilap putih 70 persen di permukaan, 3 gelembung.
5. **Lantai dan pantulan**: garis `glass-edge` 1,2px di dasar botol, pantulan botol terbalik memudar dari 25 persen ke 0.
6. **Badge level**: pil putih melayang di kanan botol (tetes + "68%") dengan garis putus-putus ke permukaan cairan.
7. **Chip kaca di puncak**: estimasi habis ("±6 bulan untuk habis").
8. **Tombol geser**: lingkaran kaca 40px di kanan; indikator halaman di bawah panggung (pil panjang gradien + titik).

## Gerak

- Gelombang: satu siklus per `dur-wave` (2600ms), berulang, amplitudo sekitar 2 persen tinggi botol.
- Sisa berubah: level naik atau turun dalam `dur-liquid` (700ms), easeOutCubic. Warna panggung berganti bersamaan.
- Kurangi animasi: gelombang berhenti, level berpindah tanpa transisi.

## Aturan

- Satu botol per panggung. Beberapa parfum: geser mendatar, panggung tidak berganti bentuk, hanya warnanya.
- Warna cairan adalah data (keluarga aroma), jangan disesuaikan dengan tema.
- Tinggi botol 93 persen dari panggung agar tutup tidak menyentuh lengkungan.
- Bentuk botol bervariasi (kotak, bulat, tabung, flask, berfaset). Panggung dan elemen lain tidak berubah.
- Teks di panggung bagian atas (peach) memakai `ink`. Teks putih hanya di bagian bawah atau di atas chip kaca yang cukup gelap.
