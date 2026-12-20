# PRD Perubahan: Saran parfum sesuai cuaca (hari ini dan besok)

| Item | Isi |
|---|---|
| **ID / berkas** | `docs/product/changes/2026-12-20-saran-parfum-sesuai-cuaca.md` |
| **Tipe** | `Fitur baru` |
| **Pemohon** | pemilik proyek · **Tanggal:** 2026-12-20 · **Prioritas:** sedang |
| **Status** | `Dikerjakan` (selesai 2026-12-20, menunggu uji pemohon) |
| **Ukuran (diisi agent)** | sedang: 2 paket baru, izin Android baru, 1 folder fitur baru, perubahan kecil di 3–4 berkas lama |

## 1. Ringkasan dan Alasan

- **Tujuan:** kartu "Pakai apa hari ini?" ikut memperhitungkan cuaca nyata di lokasi pengguna. Cuaca dilihat **sehari penuh (00.00–23.59)**, bukan satu jam, sehingga "seharian hujan" dan "cerah terus" menghasilkan saran yang berbeda.
- **Cakupan waktu:** hanya **hari ini dan besok** (2 hari), supaya ringan.
- **Siapa terdampak:** pengguna yang menyalakan fitur ini. Pengguna lain tidak melihat perubahan apa pun.
- **Prinsip:** ini fitur **pertama yang memakai internet dan lokasi** pada aplikasi yang selama ini offline. Karena itu fitur **opsional** (default mati) dan **tidak boleh merusak** kartu lama: bila offline, izin ditolak, atau fitur mati, kartu bekerja persis seperti sekarang.

## 2. Perilaku

### A. Menyalakan dan lokasi
- **Alur:** kartu "Pakai apa hari ini?" menampilkan ajakan "Sesuaikan dengan cuaca" → penjelasan singkat (apa yang dikirim: hanya koordinat kasar, apa yang disimpan: lokasi dan cache cuaca di perangkat) → minta izin lokasi **kasar** → fitur menyala.
- **Lokasi:** dibaca sekali saat menyalakan, dibulatkan ke ±2 desimal (setara area kota), disimpan di perangkat. Ada aksi "Perbarui lokasi" dan "Matikan cuaca" (hapus lokasi dan cache).
- **Izin ditolak:** fitur tetap mati, pesan singkat, tidak ditanya berulang di sesi yang sama.

### B. Data cuaca
- **Sumber:** Open-Meteo (gratis, tanpa API key), satu permintaan prakiraan per jam untuk 2 hari (hari ini dan besok, zona waktu otomatis dari lokasi). Detail parameter API diverifikasi di tahap rencana.
- **Cache:** hasil disimpan di berkas JSON lokal (via `path_provider`, tanpa perubahan skema drift). Diperbarui bila lebih dari ±3 jam, atau bila tanggal berganti. Gagal ambil data → pakai cache bila masih berlaku untuk hari itu, bila tidak → kartu lama tanpa cuaca (tanpa pesan galat yang mengganggu).

### C. Ringkasan per hari → profil
Dari 24 jam dihitung: rata-rata suhu, persentase jam hujan, rata-rata kelembapan. Satu hari masuk **satu profil** (urutan pemeriksaan dari atas):

| Profil | Syarat (awal; angka dapat disetel) | Condong ke |
|---|---|---|
| **Hujan** | jam hujan ≥ 40% | hangat: kayu, manis, nyaman (musim autumn+winter, keluarga hangat/manis/kayu) |
| **Panas/lembap** | rata-rata suhu ≥ 30 °C, atau suhu ≥ 28 °C dengan kelembapan ≥ 75% | segar, citrus, ringan (spring+summer, keluarga segar/bunga) |
| **Mendung** | jam hujan 15–40% (sempat hujan) | netral (tanpa bonus) |
| **Cerah** | selain di atas | segar, bonus setengah kekuatan; tidak ada penalti |

Jam hujan = curah hujan ≥ 0,2 mm per jam. Hari dengan data < 12 jam tidak diringkas. Ambang di atas adalah **tebakan awal** dan dikumpulkan di `weather_thresholds.dart` supaya mudah disetel. (Diselaraskan saat penyusunan rencana: "Cerah sejuk" menjadi "Cerah", dan Mendung dibedakan lewat porsi jam hujan.)

### D. Tampilan
- Dua tab di kartu: **Hari ini** dan **Besok**.
- Tiap tab: ikon dan ringkasan cuaca ("Hujan hampir seharian · 24 °C"), lalu **3 parfum dari koleksi pengguna**, masing-masing dengan alasan singkat ("Wangi hangat cocok untuk hari hujan").
- Bagian cuaca muncul **di dalam kartu yang sudah ada**; pilihan suasana (chip) tetap bekerja dan dikombinasikan dengan cuaca.
- **Besok:** filter "sudah dipakai hari ini" **tidak berlaku**; parfum yang dipakai hari ini boleh muncul besok. Bonus cuaca hanya menggeser urutan; parfum tidak pernah disingkirkan karena cuaca.

### E. Aturan penilaian
- Memakai ulang pola `dayAffinity`: porsi musim katalog dulu; bila kosong, keluarga aroma dari accord; bila itu juga kosong, tidak ada bonus.
- Indonesia tropis, jadi musim katalog dipakai sebagai "hangat" (spring+summer) dan "sejuk" (autumn+winter), bukan kalender.
- Bonus cuaca **menggantikan** bonus siang/malam hanya untuk pilihan yang ditampilkan di tab cuaca. Saran siang/malam lama tetap berlaku bila cuaca mati.

## 3. Pendekatan yang Dipertimbangkan

| Pendekatan | Kelebihan | Kekurangan |
|---|---|---|
| **1. Kartu lama + bagian cuaca opsional (dipilih)** | Perubahan kecil, aman bila gagal, memakai `pickForToday`/`dayAffinity` yang sudah teruji | Kartu jadi sedikit lebih padat |
| 2. Layar "Cuaca" terpisah | Ruang luas, kartu lama tak tersentuh | Pengguna harus membuka layar lain; fitur kurang terlihat |
| 3. Cuaca ikut otomatis tanpa opt-in | Paling mulus | Melanggar prinsip offline; minta izin lokasi tanpa konteks |

Pilihan **1** disepakati dengan pemohon. Penyimpanan cache JSON adalah **keputusan agent** (tidak ada `shared_preferences` di proyek dan skema drift tidak boleh diubah tanpa perlu).

## 4. Ruang Lingkup dan Batasan

- **Dalam cakupan:** folder baru `features/weather/` (domain: ringkasan dan profil; data: klien Open-Meteo, cache, lokasi; UI: bagian cuaca di kartu); perubahan kecil di `today_card.dart`, `today_providers.dart`, `today_picker.dart` (parameter profil cuaca), `AndroidManifest.xml` (INTERNET dan lokasi kasar), `pubspec.yaml` (paket lokasi dan HTTP); pembaruan `AGENTS.md` (baris backend), `docs/architecture/project-map.md`, `docs/api/api-contract.md` (konsumen API eksternal).
- **Di luar cakupan:** lebih dari 2 hari, merekomendasikan parfum katalog yang belum dimiliki, notifikasi cuaca, widget layar utama, pencarian kota manual (lokasi hanya dari perangkat), dukungan iOS bila belum disiapkan di proyek (`? perlu dicek di tahap rencana`).
- **Tidak boleh berubah:** skema drift dan data pengguna; perilaku "Pakai Hari Ini" saat cuaca mati (tes lama tetap berlaku); aplikasi tetap bisa dipakai penuh offline.
- **Privasi:** yang dikirim ke layanan cuaca hanya koordinat kasar. Tidak ada identitas, koleksi, atau data pemakaian yang dikirim.

## 5. Kriteria Penerimaan

- [ ] Fitur mati secara default; kartu tampil dan berperilaku persis seperti sebelumnya.
- [ ] Izin lokasi hanya diminta setelah pengguna menyalakan fitur; ditolak → fitur tetap mati tanpa galat.
- [ ] Hari dengan ≥ 40% jam hujan menaikkan parfum hangat/manis/kayu; hari panas atau lembap menaikkan parfum segar/citrus; hari mendung tidak mengubah urutan.
- [ ] Ringkasan memakai seluruh 24 jam hari itu, bukan satu jam.
- [ ] Tab "Hari ini" dan "Besok" tampil; "Besok" boleh memuat parfum yang sudah dipakai hari ini.
- [ ] Offline atau gagal ambil data: memakai cache bila masih berlaku, kalau tidak kartu lama; tidak ada crash.
- [ ] Cache tidak diambil ulang bila umurnya < 3 jam di hari yang sama.
- [ ] "Matikan cuaca" menghapus lokasi dan cache.
- [ ] Layar dan alur lain tidak berubah.

## 6. Verifikasi

- Tes unit: ringkasan 24 jam → profil (hujan, panas/lembap, cerah sejuk, mendung, batas ambang); penilaian cuaca di `pickForToday`; aturan "Besok" tidak memakai filter sudah-dipakai-hari-ini; pembacaan dan kedaluwarsa cache.
- Sesuai aturan proyek: **tidak membangun APK dan tidak menjalankan aplikasi**; pemohon menguji sendiri. Langkah uji manual disediakan setelah implementasi: nyalakan fitur, tolak izin, mode pesawat, matikan fitur.

## 7. Risiko

- **Ambang profil** adalah tebakan; mungkin perlu penyesuaian setelah dicoba.
- **Izin dan manifest rilis:** build rilis belum punya izin INTERNET; tanpa menambahkannya, fitur diam-diam gagal di APK rilis (build debug tidak memperlihatkan masalah ini).
- **Ketergantungan layanan pihak ketiga:** bila Open-Meteo berubah atau mati, fitur turun ke kartu lama.
- **Keandalan lokasi kasar** di sebagian perangkat; ditangani dengan pesan jelas dan opsi "Perbarui lokasi".

## 9. Hasil

- **Status:** `Dikerjakan` (selesai 2026-12-20, menunggu uji pemohon).
- **Dibuat:** `lib/features/weather/` — `domain/` (`weather_models`, `weather_thresholds`, `weather_summary`, `weather_affinity`), `data/` (`weather_client`, `weather_store`, `location_service`), `ui/` (`weather_providers`, `weather_widgets`); tes di `test/features/weather/` (`weather_summary_test`, `weather_picker_test`, `weather_client_test`, `weather_store_test`, `location_round_test`, `weather_controller_test`, `weather_card_test`).
- **Diubah:** `today_picker.dart` (parameter `weather`), `today_card.dart` (tab Hari ini/Besok dan ajakan menyalakan), `pubspec.yaml` (`geolocator`, `http`), `android/app/src/main/AndroidManifest.xml` (izin `INTERNET`, `ACCESS_COARSE_LOCATION`), `AGENTS.md` (baris Backend/DB).
- **API eksternal:** `GET https://api.open-meteo.com/v1/forecast` dengan `latitude`, `longitude` (dibulatkan 2 desimal), `hourly=temperature_2m,relative_humidity_2m,precipitation`, `forecast_days=2`, `timezone=auto`; tanpa kunci API; batas waktu 10 detik; gagal → cache atau kartu lama. Cache: `weather_cache.json` di folder dukungan aplikasi.
- **Keputusan rencana:** Mendung = 15–40% jam hujan, Cerah = selain itu; label "Cerah" (bukan "Cerah sejuk"); jam hujan ≥ 0,2 mm; bonus cerah setengah kekuatan; ringkasan butuh ≥ 12 jam data; "Besok" dihitung pada pukul 12.00 besok.
- **Tidak diisi:** `PROJECT_MAP.md` dan `api-contract.md` masih berupa template bootstrap (Status `TEMPLATE`), jadi tidak diisi manual; detail fitur ini ada di dokumen ini.
- **Diverifikasi:** `flutter analyze` bersih. **Belum diverifikasi:** semua tes ditulis tetapi tidak dijalankan (aturan proyek: pemohon menguji sendiri), tampilan di perangkat, build rilis dan izin INTERNET.

## 10. Persetujuan

- **Disetujui oleh:** pemohon (persetujuan langsung 2026-12-20, "disetujui, lanjut buat rencana implementasinya") · **Perubahan merusak:** tidak ada. Persetujuan mencakup paket baru (lokasi dan HTTP) dan izin Android baru (INTERNET, lokasi kasar) yang tercantum di bagian 4.
