Navigasi bawah berbentuk pil putih yang melayang di atas isi, dengan tab aktif berupa lingkaran gradien berpendar dan tombol aksi bulat di tengah.

## Struktur

- Pil: lebar layar dikurangi 2 × `gutter`, tinggi `size-nav` (66px), radius `radius-pill`, isi `surface`, `shadow-nav`. Jarak ke dasar layar 14px.
- Empat tab (dua kiri, dua kanan). Tab aktif: lingkaran 50px `g-leaf` atau `g-brand` dengan bayangan sewarna dan ikon putih. Tab lain: ikon garis `ink`, tanpa label.
- Tombol aksi tengah (opsional): lingkaran 72px `g-tangerine`, `glow-fab`, dengan cincin `bg` 9px di sekelilingnya yang membuatnya tampak tertanam. Tonjolkan 18px di atas pil.

## Aturan

- Maksimal empat tab ditambah satu tombol aksi.
- Satu tab aktif. Pindah tab: lingkaran bergeser dalam `dur-nav`.
- Konten di bawah navigasi harus bisa digulir melewatinya (beri padding bawah 96px).
- Label teks tidak ditampilkan pada pil. Beri label aksesibilitas pada tiap ikon dan, bila layar lebar, tampilkan label saat fokus.
- Tombol aksi tengah hanya muncul di layar yang punya aksi utama (mis. Beranda).
