Tombol berbentuk pil penuh dengan gradien dan bayangan berpendar sewarna.

## Varian

| Varian | Isi | Teks | Bayangan | Dipakai untuk |
| --- | --- | --- | --- | --- |
| Utama | `g-brand` | `on-brand` | `glow-brand` | satu aksi utama per layar ("Semprot sekarang") |
| Glossy putih | `surface` | `leaf-deep` | `shadow-glass-button` | di atas banner berwarna |
| Tangerine | `g-tangerine` | `on-brand` | `glow-tangerine` | aksi bergairah, tombol semprot |
| Lembut | `surface-tint` | `brand-deep` | tanpa | aksi sekunder ("Batal") |
| Nonaktif | `surface-tint` | `ink-faint` | tanpa | tidak bisa ditekan |
| Ikon | `surface` | `ink` | `shadow-soft` | tombol bulat 42px (area sentuh 44px) |

## Aturan

- Tinggi 52px (`size-button`), 44px untuk tombol kecil di dalam banner. Padding horizontal 20 sampai 32px.
- Radius selalu `radius-pill`.
- Label memakai gaya `button` (15px, 600) dan kata kerja.
- Satu tombol utama per layar. Tombol utama dan tangerine tidak muncul berdampingan.
- Saat ditekan: turun 2px dan bayangan mengecil dalam `dur-micro`.
- Tombol nonaktif tidak punya bayangan.
