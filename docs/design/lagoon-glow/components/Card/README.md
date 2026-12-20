Tiga jenis kartu: kartu progres bergradien, tile kategori bergradien, dan list tile putih.

## Jenis

| Jenis | Isi | Radius | Bayangan | Dipakai untuk |
| --- | --- | --- | --- | --- |
| Progres | `g-brand` | `radius-lg` (22) | `glow-brand` | status satu hal yang berjalan (sisa parfum, progres) |
| Tile | `g-tangerine`, `g-berry`, atau `g-leaf` | `radius-xl` (26 sampai 28) | glow sewarna | kategori atau suasana, dengan satu bentuk 3D |
| List tile | `surface` | `radius-lg` | `shadow-soft` | baris daftar: ikon kotak gradien, judul, subjudul |

## Aturan

- Padding 12 sampai 18px. Kartu progres `g-brand`: teks putih penuh (4,5:1 ke atas), jangan diberi transparansi. Tile `g-tangerine`, `g-berry`, `g-leaf`: judul 20px/700 putih; teks kecil di dalamnya memakai `ink` atau chip putih.
- Ikon kotak di list tile: 52px, radius 14 sampai 16px, gradien keluarga yang berbeda per baris agar mudah dipindai.
- Jangan menumpuk kartu gradien lebih dari dua dalam satu layar tanpa jeda berwarna `bg`.
- Tidak ada garis tepi. Kedalaman datang dari bayangan.
- Slider di kartu progres: track putih 27 persen, isi putih 67 persen, knob putih 14px dengan bayangan kecil.
- Seluruh kartu yang bisa diketuk punya area sentuh penuh dan efek tekan (turun 2px).
