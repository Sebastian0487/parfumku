# Saran Parfum Sesuai Cuaca Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Kartu "Pakai apa hari ini?" bisa (opsional) menyarankan parfum koleksi menurut ringkasan cuaca sehari penuh, untuk tab Hari ini dan Besok.

**Architecture:** Folder fitur baru `lib/features/weather/` (domain murni, data, ui). Prakiraan per jam Open-Meteo (2 hari) diringkas per hari menjadi satu `WeatherProfile`; profil itu menjadi parameter baru `weather` di `pickForToday` dan memakai ulang `dayAffinity`. Status (aktif, lokasi kasar, cache jam) disimpan di satu berkas JSON lokal, tanpa menyentuh skema drift.

**Tech Stack:** Flutter, Riverpod 3 (`AsyncNotifier`), paket baru `geolocator` dan `http`, `path_provider` (sudah ada).

**Spec:** [docs/product/changes/2026-12-20-saran-parfum-sesuai-cuaca.md](../../product/changes/2026-12-20-saran-parfum-sesuai-cuaca.md)

## Global Constraints

- Fitur **mati secara default**; bila mati, offline, izin ditolak, atau fetch gagal, kartu bekerja **persis seperti sebelumnya** (tes lama tidak boleh berubah perilakunya).
- Cakupan waktu hanya **hari ini dan besok** (`forecast_days=2`).
- Hanya parfum **koleksi**; bonus cuaca **menggeser urutan, tidak pernah menyingkirkan** parfum.
- Skema drift dan data pengguna **tidak diubah**; cache = berkas JSON via `path_provider`.
- Yang dikirim ke layanan cuaca hanya **koordinat kasar** (dibulatkan 2 desimal).
- Cache diperbarui bila umur > **3 jam** atau tanggal berganti.
- Izin Android: `INTERNET` dan `ACCESS_COARSE_LOCATION` di `android/app/src/main/AndroidManifest.xml` (manifest rilis).
- Teks UI Bahasa Indonesia; ikuti `AppTokens` dan widget yang ada (`AppCard`), satu file satu tanggung jawab, komentar minimal.
- **Aturan sesi pemohon (memori `no-apk-build`):** jangan menjalankan `flutter test`, `flutter run`, `flutter build`. Tes **ditulis** (PRD bagian 6) tetapi **tidak dijalankan**; verifikasi otomatis hanya satu kali `flutter analyze` di akhir. Karena itu rencana ini tidak punya langkah "jalankan tes, harus gagal/lulus" dan **tidak ada langkah commit** (pohon kerja sudah berisi perubahan lain yang belum di-commit; commit hanya bila pemohon meminta).

## Keputusan Rencana (mengisi celah PRD, tolong dicek)

1. **Klasifikasi profil** (urutan periksa): `rainFraction ≥ 0.40` → **hujan**; `avgTemp ≥ 30` atau (`avgTemp ≥ 28` dan `avgHumidity ≥ 75`) → **panas**; `rainFraction ≥ 0.15` → **mendung** (sempat hujan, netral); selain itu → **cerah**. PRD menulis "Mendung = selain di atas" tanpa cara membedakannya dari Cerah sejuk; rencana ini membedakannya dengan porsi jam hujan 15–40%. Label UI profil cerah adalah "Cerah" (bukan "Cerah sejuk", karena 27 °C tidak sejuk di Indonesia). Tabel PRD bagian 2C disesuaikan di Task 1.
2. **Jam hujan:** curah hujan per jam ≥ 0,2 mm (variabel `precipitation`, tanpa peluang hujan).
3. **Kekuatan bonus:** hujan dan panas = 1,0; cerah = 0,5; mendung = tanpa bonus. Bobot skor memakai `kDayPartWeight` yang sudah ada.
4. **Hari tanpa data cukup:** ringkasan butuh ≥ 12 jam data hari itu; kurang dari itu tidak ada ringkasan (tab hari itu tidak tampil).
5. **Besok:** `pickForToday` dipanggil dengan `now` = besok pukul 12.00, sehingga filter "sudah dipakai hari ini" tidak berlaku dengan sendirinya (tanpa parameter baru).
6. **Kartu:** saat cuaca aktif, bagian "Disesuaikan dengan waktu" digantikan tab cuaca; pilihan suasana (chip) tetap berlaku.
7. **iOS:** proyek hanya punya folder `android/` dan `web/` (tidak ada `ios/`), jadi iOS tidak dikerjakan; web tidak diuji.

## Review Focus

1. Larik per jam dari API berisi `null` (jam hilang) → jam itu dilewati, tidak crash (Task 3).
2. Hari dengan data < 12 jam → tidak ada ringkasan, tidak ada tab hari itu (Task 1).
3. Lewat tengah malam saat offline: cache kemarin masih memuat jam hari ini → tab Hari ini tetap tampil dari cache, Besok tidak (Task 4).
4. Izin ditolak, ditolak permanen, atau layanan lokasi mati → fitur tetap mati dengan hasil spesifik, tanpa galat tak tertangani (Task 4).
5. Semua parfum sudah dipakai hari ini → tab Hari ini menampilkan pesan "sudah dipakai", tab Besok tetap menampilkan saran (Task 2).
6. Berkas cache rusak atau plugin penyimpanan tidak tersedia (tes lama) → dianggap mati, kartu lama tetap berjalan (Task 3 dan 4).

## File Structure

| Berkas | Tanggung jawab |
|---|---|
| `lib/features/weather/domain/weather_models.dart` | `GeoPoint`, `HourlyWeather`, `WeatherProfile`, `DaySummary`, `WeatherState` |
| `lib/features/weather/domain/weather_thresholds.dart` | semua ambang dan konstanta (satu tempat untuk disetel) |
| `lib/features/weather/domain/weather_summary.dart` | `classifyDay`, `summarizeDay` |
| `lib/features/weather/domain/weather_affinity.dart` | `weatherAffinity` |
| `lib/features/weather/data/weather_client.dart` | `parseHourly`, `WeatherClient`, `WeatherFetchException` |
| `lib/features/weather/data/weather_store.dart` | `WeatherStore` (baca/tulis/hapus JSON) |
| `lib/features/weather/data/location_service.dart` | `LocationService`, `GeolocatorLocationService`, `roundCoarse` |
| `lib/features/weather/ui/weather_providers.dart` | provider, `WeatherController`, `weatherDaysProvider`, `weatherPicksProvider` |
| `lib/features/weather/ui/weather_widgets.dart` | `WeatherEnableTile`, `WeatherSummaryHeader` |
| ubah `lib/features/today/domain/today_picker.dart` | parameter `weather` |
| ubah `lib/features/today/ui/today_card.dart` | tab cuaca dan ajakan menyalakan |
| ubah `pubspec.yaml`, `android/app/src/main/AndroidManifest.xml` | paket dan izin |
| tes di `test/features/weather/` dan `test/features/today/` | lihat tiap task |

---

### Task 1: Domain cuaca (model, ringkasan, afinitas)

**Files:**
- Create: `lib/features/weather/domain/weather_models.dart`, `weather_thresholds.dart`, `weather_summary.dart`, `weather_affinity.dart`
- Test: `test/features/weather/weather_summary_test.dart`
- Modify: `docs/product/changes/2026-12-20-saran-parfum-sesuai-cuaca.md` (tabel profil bagian 2C)

**Interfaces:**
- Produces (`weather_models.dart`):
  - `class GeoPoint { const GeoPoint(double lat, double lon); final double lat, lon; Map<String, dynamic> toJson(); factory GeoPoint.fromJson(Map<String, dynamic>); ==/hashCode }`
  - `class HourlyWeather { const HourlyWeather({required DateTime time, required double tempC, required double humidity, required double precipMm}); toJson(); factory fromJson }` (`time` waktu lokal tanpa zona, apa adanya dari API)
  - `enum WeatherProfile { hujan, panas, mendung, cerah }` dengan field `String label` ('Hujan', 'Panas', 'Mendung', 'Cerah'), `String reasonLabel` ('hari hujan', 'hari panas', 'hari mendung', 'hari cerah'), `double strength` (1.0, 1.0, 0.0, 0.5)
  - `class DaySummary { const DaySummary({required DateTime date, required double avgTempC, required double rainFraction, required double avgHumidity, required WeatherProfile profile}); String get headline }`
  - `class WeatherState { const WeatherState({required bool enabled, GeoPoint? location, DateTime? fetchedAt, List<HourlyWeather> hours = const []}); static const off; copyWith; toJson(); factory fromJson }`
- Produces (`weather_thresholds.dart`): `kRainHourMm = 0.2`, `kRainyDayFraction = 0.4`, `kCloudyDayFraction = 0.15`, `kAlmostAllDayRainFraction = 0.7`, `kHotTempC = 30.0`, `kWarmTempC = 28.0`, `kHumidPercent = 75.0`, `kMinHoursForSummary = 12`, `kWeatherCacheMaxAge = Duration(hours: 3)`, `kLocationDecimals = 2`, `kTomorrowReferenceHour = 12`
- Produces (`weather_summary.dart`): `WeatherProfile classifyDay({required double avgTempC, required double rainFraction, required double avgHumidity})`; `DaySummary? summarizeDay(List<HourlyWeather> hours, DateTime day)` (hanya jam yang tanggalnya sama dengan `day`; `null` bila < `kMinHoursForSummary`)
- Produces (`weather_affinity.dart`): `double? weatherAffinity(WeatherProfile profile, Seasons? seasons, List<AccordWeight> accords)`

- [ ] **Step 1: Tulis tes** di `test/features/weather/weather_summary_test.dart` (helper `hoursOf(DateTime day, {required double temp, double humidity = 60, int rainyHours = 0, int count = 24})` membuat jam 0..count-1 dengan `precipMm` 1.0 pada `rainyHours` jam pertama dan 0 sisanya). Nama tes dan assertion:
  - `'10 of 24 rainy hours is hujan, 9 of 24 is only mendung'`: `summarizeDay(hoursOf(d, temp: 26, rainyHours: 10), d)!.profile == hujan`; `rainyHours: 9` → `mendung`.
  - `'rain beats heat'`: `temp: 32, rainyHours: 12` → `hujan`.
  - `'hot or hot and humid is panas'`: `temp: 31, humidity: 60` → `panas`; `temp: 28, humidity: 75` → `panas`; `temp: 28, humidity: 74` → `cerah`; `temp: 27.9, humidity: 90` → `cerah`.
  - `'a little rain is mendung, almost none is cerah'`: `temp: 26, rainyHours: 4` → `mendung`; `rainyHours: 3` → `cerah`.
  - `'only the requested date counts'`: 48 jam (hari ini cerah `temp: 26`, besok `rainyHours: 12`) → ringkasan hari ini `cerah`, besok `hujan`.
  - `'fewer than 12 hours gives no summary'`: `count: 11` → `null`; `count: 12` → tidak null.
  - `'headline'`: `rainyHours: 18, temp: 24` → `'Hujan hampir seharian · 24 °C'`; `rainyHours: 10, temp: 24` → `'Sering hujan · 24 °C'`; panas → `'Panas dan lembap · 31 °C'` untuk `temp: 31`; cerah → `'Cerah · 26 °C'`; mendung → `'Mendung, sempat hujan · 26 °C'`.
  - `'affinity'`: seasons `(winter: .4, autumn: .3, spring: .2, summer: .1)` → hujan `closeTo(0.7, 1e-9)`; accords `rankedAccords(['citrus','aquatic'])` tanpa seasons → panas `closeTo(1, 1e-9)`, cerah `closeTo(0.75, 1e-9)`, hujan `closeTo(0, 1e-9)`; mendung → `isNull`; panas tanpa seasons dan tanpa accords → `isNull`.

- [ ] **Step 2: Implementasi model dan konstanta** di `weather_models.dart` dan `weather_thresholds.dart` sesuai blok Interfaces. `WeatherState.off = WeatherState(enabled: false)`. `headline` per profil: hujan → `rainFraction >= kAlmostAllDayRainFraction ? 'Hujan hampir seharian' : 'Sering hujan'`; panas → 'Panas dan lembap'; cerah → 'Cerah'; mendung → 'Mendung, sempat hujan'; lalu `' · ${avgTempC.round()} °C'`.

- [ ] **Step 3: Implementasi `classifyDay` dan `summarizeDay`** di `weather_summary.dart` dengan urutan keputusan persis seperti "Keputusan Rencana" nomor 1. `rainFraction` = jam dengan `precipMm >= kRainHourMm` dibagi jumlah jam hari itu.

- [ ] **Step 4: Implementasi `weatherAffinity`** di `weather_affinity.dart`: mendung → `null`; selain itu `share = dayAffinity(profile == hujan ? DayPart.malam : DayPart.siang, seasons, accords)` (impor `today/domain/day_part.dart`; `null` bila `share` null), hasil `0.5 + (share - 0.5) * profile.strength`.

- [ ] **Step 5: Sesuaikan PRD** bagian 2C: ganti tabel profil dengan klasifikasi dari "Keputusan Rencana" nomor 1 dan 2 (Cerah menggantikan "Cerah sejuk"; Mendung = jam hujan 15–40%).

- [ ] **Step 6: Verifikasi:** `flutter analyze lib/features/weather test/features/weather` → "No issues found". (Tes tidak dijalankan; lihat Global Constraints.)

---

### Task 2: `pickForToday` menerima profil cuaca

**Files:**
- Modify: `lib/features/today/domain/today_picker.dart`
- Test: `test/features/weather/weather_picker_test.dart` (baru; memakai helper `snap` dari `test/helpers/snapshots.dart`)

**Interfaces:**
- Consumes: `WeatherProfile` (`reasonLabel`), `weatherAffinity` dari Task 1.
- Produces: `pickForToday({..., WeatherProfile? weather})`; parameter baru bersifat opsional, tanpa nilai ⇒ perilaku lama persis.

- [ ] **Step 1: Tulis tes** (`now = DateTime(2026, 12, 20, 13)`; `fresh = snap(name: 'Segar', accords: ['citrus'], remainingMl: 50, lastUsedAt: now.subtract(Duration(days: 2)))`, `warm = snap(name: 'Hangat', accords: ['vanilla'], ...sama)`):
  - `'hujan puts warm first, panas puts fresh first'`: urutan `perfumeName` dengan `weather: hujan` → `first == 'Hangat'`; `panas` → `'Segar'`.
  - `'weather replaces the day part'`: `dayPart: DayPart.siang, weather: hujan` → `first == 'Hangat'`.
  - `'mendung changes nothing'`: urutan `weather: mendung` sama dengan urutan `weather: null`.
  - `'nothing is removed because of weather'`: `picks` ada 2 untuk `hujan`.
  - `'weather reason comes first'`: pick `Hangat` dengan `hujan` punya `reason == 'Pas untuk hari hujan'`.
  - `'today excludes bottles used today, tomorrow does not'` (Review Focus 5): botol `Hangat` dengan `lastUsedAt: now`; hasil `now` → `picks` tidak memuat `Hangat` dan bila semua botol terpakai `allUsedToday == true`; hasil dengan `now: DateTime(2026, 12, 21, kTomorrowReferenceHour)` → `picks` memuat `Hangat` dan `allUsedToday == false`.

- [ ] **Step 2: Implementasi** di `today_picker.dart`: tambah field `weather` ke `_Ctx`. `affinity(b)`: bila `weather != null` pakai `weatherAffinity(weather, seasons[b.perfumeId], b.accords)` (menggantikan `dayPart`); `score` tidak berubah. `reason(b, occasion)`: bila `weather != null` dan afinitas ≥ `kDayPartReasonAffinity` kembalikan `'Pas untuk ${weather.reasonLabel}'` **sebelum** pemeriksaan idle dan sisa isi (agar alasan cuaca tampil di tab cuaca); selain itu urutan lama. Teruskan `weather` dari `pickForToday` ke `_Ctx`.

- [ ] **Step 3: Verifikasi:** `flutter analyze lib/features/today test/features/weather` → bersih. Pastikan tes lama `today_picker_test.dart` dan `day_part_test.dart` tidak perlu diubah (parameter opsional).

---

### Task 3: Data: klien, penyimpanan, lokasi, dependensi, izin

**Files:**
- Modify: `pubspec.yaml` (lewat perintah), `android/app/src/main/AndroidManifest.xml`
- Create: `lib/features/weather/data/weather_client.dart`, `weather_store.dart`, `location_service.dart`
- Test: `test/features/weather/weather_client_test.dart`, `weather_store_test.dart`, `location_round_test.dart`

**Interfaces:**
- Consumes: `GeoPoint`, `HourlyWeather`, `WeatherState` (Task 1).
- Produces:
  - `List<HourlyWeather> parseHourly(Map<String, dynamic> json)`; `class WeatherFetchException implements Exception`; `class WeatherClient { WeatherClient(http.Client client); Future<List<HourlyWeather>> fetchHourly(GeoPoint p); }`
  - `class WeatherStore { WeatherStore(File file); Future<WeatherState> read(); Future<void> write(WeatherState s); Future<void> clear(); }` (`read` mengembalikan `WeatherState.off` bila berkas tak ada atau rusak)
  - `enum LocationFailure { serviceOff, denied, deniedForever, error }`; `typedef LocationOutcome = ({GeoPoint? point, LocationFailure? failure});` `abstract class LocationService { Future<LocationOutcome> locate(); }`; `class GeolocatorLocationService implements LocationService`; `GeoPoint roundCoarse(double lat, double lon)`

- [ ] **Step 1: Tambah dependensi:** `flutter pub add geolocator http` (menulis `pubspec.yaml` dan `pubspec.lock`; tidak memicu build).

- [ ] **Step 2: Tambah izin** sebagai anak langsung `<manifest>` (di atas `<application>`): `android.permission.INTERNET` dan `android.permission.ACCESS_COARSE_LOCATION`. Tanpa `ACCESS_FINE_LOCATION`.

- [ ] **Step 3: Tulis tes:**
  - `weather_client_test.dart` (`MockClient` dari `package:http/testing.dart`):
    - `'parses hourly arrays'`: JSON `{hourly: {time: ['2026-12-20T00:00','2026-12-20T01:00'], temperature_2m: [25.5, 25.0], relative_humidity_2m: [80, 82], precipitation: [0.0, 1.2]}}` → 2 `HourlyWeather`, `[1].precipMm == 1.2`, `[0].time == DateTime(2026, 12, 20, 0)`.
    - `'skips hours with null values'` (Review Focus 1): `temperature_2m: [25.5, null]` → panjang 1.
    - `'request has the expected query'`: `fetchHourly(GeoPoint(-6.21, 106.85))` menghasilkan permintaan GET ke host `api.open-meteo.com`, path `/v1/forecast`, query `latitude=-6.21`, `longitude=106.85`, `forecast_days=2`, `timezone=auto`, `hourly=temperature_2m,relative_humidity_2m,precipitation`.
    - `'non-200 or invalid body throws WeatherFetchException'`: status 500 dan body `'bukan json'` dengan status 200 → keduanya `throwsA(isA<WeatherFetchException>())`.
  - `weather_store_test.dart` (direktori sementara `Directory.systemTemp.createTempSync()`): round-trip `write`→`read` mempertahankan `enabled`, `location`, `fetchedAt`, `hours`; berkas tak ada → `WeatherState.off`; berkas berisi `'{rusak'` → `WeatherState.off` (Review Focus 6); `clear` menghapus berkas lalu `read` → `off`.
  - `location_round_test.dart`: `roundCoarse(-6.2088, 106.8456) == GeoPoint(-6.21, 106.85)`.

- [ ] **Step 4: Implementasi `weather_client.dart`.** Endpoint `https://api.open-meteo.com/v1/forecast` dengan query pada Step 3; `timeout` 10 detik; status ≠ 200, JSON tidak valid, atau `TimeoutException`/`ClientException` → `WeatherFetchException`. `parseHourly` melewati indeks yang salah satu nilainya `null` atau bukan angka. Verifikasi nama variabel `temperature_2m`, `relative_humidity_2m`, `precipitation` di https://open-meteo.com/en/docs sebelum menyelesaikan.

- [ ] **Step 5: Implementasi `weather_store.dart`:** JSON memakai `WeatherState.toJson/fromJson`; setiap kegagalan membaca/parse → `WeatherState.off`.

- [ ] **Step 6: Implementasi `location_service.dart`:** `GeolocatorLocationService.locate()` urutan: `Geolocator.isLocationServiceEnabled()` false → `serviceOff`; `checkPermission()` = `denied` → `requestPermission()`; hasil `denied` → `denied`, `deniedForever` → `deniedForever`; lalu `getCurrentPosition` dengan akurasi rendah dan batas waktu 15 detik; kegagalan apa pun → `error`; sukses → `roundCoarse(lat, lon)` dengan `kLocationDecimals`. Cek tanda tangan `getCurrentPosition`/`LocationSettings` pada versi geolocator yang terpasang.

- [ ] **Step 7: Verifikasi:** `flutter analyze lib/features/weather test/features/weather` → bersih.

---

### Task 4: Provider dan controller

**Files:**
- Create: `lib/features/weather/ui/weather_providers.dart`
- Test: `test/features/weather/weather_controller_test.dart`

**Interfaces:**
- Consumes: Task 1 (model, `summarizeDay`), Task 2 (`pickForToday(weather:)`), Task 3 (`WeatherClient`, `WeatherStore`, `LocationService`); dari kode lama: `bottleSnapshotsProvider`, `userOccasionsProvider`, `todaySeasonsProvider`, `Occasion`, `TodayResult`.
- Produces:
  - `weatherNowProvider = Provider<DateTime Function()>((_) => DateTime.now)` (agar tes mengatur jam)
  - `weatherStoreProvider = FutureProvider<WeatherStore>` (berkas `weather_cache.json` di `getApplicationSupportDirectory()`), `weatherClientProvider = Provider<WeatherClient>`, `locationServiceProvider = Provider<LocationService>`
  - `enum EnableResult { ok, serviceOff, denied, deniedForever, error }`
  - `class WeatherController extends AsyncNotifier<WeatherState>` dengan `Future<EnableResult> enable()`, `Future<EnableResult> updateLocation()`, `Future<void> disable()`, `Future<void> refresh()`; `weatherControllerProvider = AsyncNotifierProvider<WeatherController, WeatherState>(WeatherController.new)`
  - `class WeatherDays { const WeatherDays({required DaySummary today, DaySummary? tomorrow}); }`; `weatherDaysProvider = Provider<WeatherDays?>` (`null` bila mati atau ringkasan hari ini tak ada)
  - `weatherPicksProvider = Provider.family<TodayResult?, ({bool tomorrow, Occasion? occasion})>` (`null` bila ringkasan hari itu tak ada); hari ini memakai `now` dari `weatherNowProvider`, besok memakai `DateTime(y, m, d + 1, kTomorrowReferenceHour)`; `dayPart` tidak diberikan; `weather` = profil ringkasan hari itu.

- [ ] **Step 1: Tulis tes** memakai `ProviderContainer` dengan override: `weatherNowProvider` → jam tetap `DateTime(2026, 12, 20, 9)`, `weatherStoreProvider` → `WeatherStore` pada berkas sementara, `weatherClientProvider` → `WeatherClient(MockClient(...))` yang menghitung jumlah panggilan, `locationServiceProvider` → fake dengan hasil yang dapat diatur. Helper membuat 48 jam (hari ini dan besok). Tes:
  - `'enable stores location and fetches'`: `enable()` → `EnableResult.ok`; state `enabled == true`, `location == GeoPoint(-6.21, 106.85)`, `hours` tidak kosong, berkas tertulis; `weatherDaysProvider` memiliki `today` dan `tomorrow`.
  - `'enable failures keep the feature off'` (Review Focus 4): fake mengembalikan `serviceOff`, `denied`, `deniedForever`, `error` → hasil `EnableResult` yang sesuai, state `enabled == false`, tidak ada panggilan HTTP.
  - `'fresh cache is not refetched'`: store berisi state aktif `fetchedAt` 1 jam lalu pada hari yang sama → setelah `build`, panggilan HTTP = 0.
  - `'stale cache is refetched'`: `fetchedAt` 4 jam lalu → 1 panggilan; `fetchedAt` kemarin → 1 panggilan.
  - `'failed refresh keeps the old cache'`: client melempar → state tetap `enabled`, `hours` lama utuh.
  - `'yesterday cache still serves today'` (Review Focus 3): store berisi jam kemarin dan hari ini (tanpa besok), fetch gagal → `weatherDaysProvider!.today` tidak null dan `tomorrow == null`.
  - `'disable clears everything'`: `disable()` → state `WeatherState.off`, berkas terhapus, `weatherDaysProvider == null`.
  - `'broken storage is treated as off'` (Review Focus 6): `weatherStoreProvider` dioverride agar melempar → state `WeatherState.off`, tidak ada error pada `weatherControllerProvider`.
  - `'tomorrow picks are not blocked by usage today'`: satu botol dengan `lastUsedAt` hari ini → `weatherPicksProvider((tomorrow: false, occasion: null))!.allUsedToday == true`, `weatherPicksProvider((tomorrow: true, occasion: null))!.picks` berisi botol itu. (Botol datang dari override `bottleSnapshotsProvider` memakai helper `snap`.)

- [ ] **Step 2: Implementasi providers dan controller.** `build()`: baca store (bungkus `try/catch`; kegagalan apa pun → `WeatherState.off`); bila `enabled` dan basi (`fetchedAt == null`, umur > `kWeatherCacheMaxAge`, atau tanggal `fetchedAt` ≠ tanggal `weatherNowProvider()`), panggil refresh **tanpa menunggu hasilnya** untuk render pertama dan biarkan hasilnya memperbarui `state`; kegagalan refresh tidak mengubah state. `enable()` = `locationService.locate()` → bila gagal kembalikan `EnableResult` padanan; bila sukses simpan `enabled: true` + lokasi, lalu `refresh()` (kegagalan fetch tetap `ok`, karena lokasi sudah tersimpan dan UI tampil seperti sebelumnya sampai data ada). `updateLocation()` sama tetapi mempertahankan `enabled`. `disable()` = `store.clear()` lalu `state = AsyncData(WeatherState.off)`. `weatherDaysProvider` memakai `summarizeDay` untuk hari ini dan besok dari `hours` state. `weatherPicksProvider` mengikuti definisi di Interfaces.

- [ ] **Step 3: Verifikasi:** `flutter analyze lib/features/weather test/features/weather` → bersih.

---

### Task 5: UI: tab cuaca di kartu "Pakai apa hari ini?"

**Files:**
- Create: `lib/features/weather/ui/weather_widgets.dart`
- Modify: `lib/features/today/ui/today_card.dart`
- Test: `test/features/weather/weather_card_test.dart` (baru); `test/features/today/today_card_test.dart` **tidak diubah** dan harus tetap valid.

**Interfaces:**
- Consumes: `weatherControllerProvider`, `weatherDaysProvider`, `weatherPicksProvider`, `EnableResult`, `DaySummary` (Task 1 dan 4); dari `today_card.dart`: `_PickTile` tetap privat dan dipakai ulang di berkas yang sama.
- Produces:
  - `class WeatherEnableTile extends ConsumerWidget` (tombol teks "Sesuaikan dengan cuaca"; ketuk → dialog penjelasan: "Lokasi kasar perangkat dipakai sekali untuk mengambil prakiraan cuaca dari Open-Meteo. Hanya koordinat kasar yang dikirim; koleksimu tidak. Bisa dimatikan kapan saja." dengan tombol "Batal" dan "Nyalakan"; "Nyalakan" memanggil `enable()` dan menampilkan `SnackBar` untuk hasil non-`ok`: serviceOff "Layanan lokasi mati; nyalakan di pengaturan perangkat", denied "Izin lokasi ditolak", deniedForever "Izin lokasi ditolak permanen; ubah di pengaturan aplikasi", error "Lokasi belum bisa dibaca; coba lagi")
  - `class WeatherSummaryHeader extends ConsumerWidget` (`const WeatherSummaryHeader({required DaySummary summary})`: ikon profil + `summary.headline`, menu titik tiga berisi "Perbarui lokasi" (`updateLocation()`, `SnackBar` bila gagal) dan "Matikan cuaca" (`disable()`)); ikon: hujan `Icons.umbrella_outlined`, panas `Icons.thermostat`, cerah `Icons.wb_sunny_outlined`, mendung `Icons.cloud_outlined`.

- [ ] **Step 1: Tulis tes** `weather_card_test.dart` (pola `today_card_test.dart`: `useTallScreen`, `TestDbs`, `addOwned`; tambahkan override `weatherControllerProvider` dengan notifier palsu yang mengembalikan state yang ditentukan tes, dan `weatherNowProvider` tetap):
  - `'shows the enable tile when weather is off'`: ada teks `'Sesuaikan dengan cuaca'`, tidak ada `'Besok'`; ketuk → dialog dengan teks `'Nyalakan'`; ketuk "Batal" → dialog tertutup dan fake `enable` tidak terpanggil; ketuk "Nyalakan" → fake `enable` terpanggil sekali.
  - `'shows today and tomorrow tabs with the weather headline'`: state aktif dengan 48 jam (hari ini hujan 18 jam `temp 24`, besok cerah `temp 26`) → ada `'Hari ini'`, `'Besok'`, teks `'Hujan hampir seharian · 24 °C'`; ketuk `'Besok'` → teks `'Cerah · 26 °C'`; tidak ada teks `'Disesuaikan dengan waktu'`.
  - `'tomorrow tab is hidden when only today has data'`: hanya 24 jam hari ini → ada `'Hujan hampir seharian · 24 °C'`, tidak ada `'Besok'`.
  - `'rainy today puts the warm perfume first'`: dua botol (`citrus`, `vanilla`) → pada tab Hari ini dengan hari hujan, tile pertama berjudul botol `vanilla`.

- [ ] **Step 2: Implementasi `weather_widgets.dart`** sesuai Interfaces; pesan dan label persis seperti di atas.

- [ ] **Step 3: Ubah `today_card.dart`:** tambah state `bool _tomorrow = false`. Di `build`, `final days = ref.watch(weatherDaysProvider)`. Bila `days == null`: tampilan lama tidak berubah, ditambah `const WeatherEnableTile()` di bawah baris keterangan waktu. Bila `days != null`: tampilkan `SegmentedButton<bool>` ('Hari ini' / 'Besok'; 'Besok' hanya bila `days.tomorrow != null`), lalu `WeatherSummaryHeader` untuk hari terpilih, lalu daftar `_PickTile` dari `weatherPicksProvider((tomorrow: _tomorrow, occasion: _occasion))`; pesan "Semua parfum sudah dipakai hari ini" hanya untuk tab Hari ini; baris "Disesuaikan dengan waktu" tidak ditampilkan. Bila `weatherPicksProvider` mengembalikan `null` untuk tab terpilih, jatuh ke `todayProvider(_occasion)` (daftar lama). Reset `_tomorrow = false` bila `days.tomorrow` menjadi `null`.

- [ ] **Step 4: Verifikasi:** `flutter analyze lib/features/today lib/features/weather test` → bersih. Periksa dengan membaca bahwa `today_card_test.dart` dan tes layar Beranda yang memuat `TodayCard` tetap valid: `weatherControllerProvider` bawaan memakai `path_provider`, gagal di tes, dan sudah ditangani `try/catch` Task 4 (hasil `off`), jadi tampilan lama tetap muncul.

---

### Task 6: Dokumen dan penutup

**Files:**
- Modify: `docs/architecture/PROJECT_MAP.md`, `docs/api/api-contract.md`, `AGENTS.md` (baris Perintah Penting), `docs/product/changes/2026-12-20-saran-parfum-sesuai-cuaca.md`

- [ ] **Step 1: `PROJECT_MAP.md`:** tambah entri `lib/features/weather/` (domain, data, ui) dengan satu baris tanggung jawab tiap berkas; sebut cache `weather_cache.json` di folder dukungan aplikasi.
- [ ] **Step 2: `api-contract.md`:** tambah bagian "Konsumen API eksternal": Open-Meteo `GET https://api.open-meteo.com/v1/forecast` (parameter dan variabel dari Task 3, tanpa kunci API, hanya koordinat kasar dikirim, batas waktu 10 detik, kegagalan → kartu lama).
- [ ] **Step 3: `AGENTS.md`:** ubah "Backend/DB: offline (drift/SQLite)" menjadi menyebut bahwa satu fitur opsional (cuaca) memakai internet.
- [ ] **Step 4: PRD:** status → `Dikerjakan` lalu bagian 9 "Hasil" (dibuat, diubah, diverifikasi: `flutter analyze` hasil Step 5; belum diverifikasi: semua tes ditulis tetapi tidak dijalankan, tampilan di perangkat, izin rilis).
- [ ] **Step 5: `flutter analyze`** pada seluruh proyek sekali → "No issues found" (bila ada temuan di berkas yang disentuh rencana ini, perbaiki; temuan lain di luar cakupan dilaporkan, tidak diubah).
- [ ] **Step 6: Laporan akhir** memuat daftar uji manual untuk pemohon: (1) jalankan `flutter test test/features/weather test/features/today`; (2) pasang build debug, buka Beranda, kartu menampilkan "Sesuaikan dengan cuaca"; (3) ketuk → dialog → "Nyalakan" → izinkan lokasi → muncul tab Hari ini/Besok dengan ringkasan cuaca dan 3 parfum; (4) ganti tab Besok; (5) mode pesawat + buka ulang aplikasi → tab tetap tampil dari cache; (6) menu titik tiga → "Perbarui lokasi", lalu "Matikan cuaca" → kartu kembali seperti semula; (7) tolak izin lokasi → pesan "Izin lokasi ditolak" dan kartu lama tetap; (8) bangun APK rilis dan ulangi langkah 3 (memastikan izin INTERNET di manifest rilis).

---

## Self-Review

- **Spec coverage:** opt-in dan default mati (Task 4, 5); lokasi kasar dan izin (Task 3, 4, 5); Open-Meteo 2 hari (Task 3); cache 3 jam dan ganti hari, offline (Task 4); ringkasan 24 jam → profil (Task 1); tab Hari ini/Besok, 3 parfum, alasan (Task 2, 5); "Besok" tanpa filter sudah-dipakai (Task 2, 4); hanya koleksi (memakai `bottleSnapshotsProvider`); skema tak berubah (cache JSON); "Matikan cuaca" menghapus lokasi dan cache (Task 4, 5); dokumen (Task 6). Celah PRD (Mendung vs Cerah, label, jam hujan) dijawab di "Keputusan Rencana" dan PRD diselaraskan di Task 1.
- **Konsistensi tipe:** `WeatherProfile`, `DaySummary`, `WeatherState`, `GeoPoint`, `HourlyWeather`, `kTomorrowReferenceHour`, `EnableResult`, `weatherPicksProvider` key `({bool tomorrow, Occasion? occasion})` dipakai seragam di Task 1–5.
- **Proporsi:** rencana mendefinisikan tanda tangan, nilai, dan assertion tes; badan fungsi diserahkan ke implementer kecuali urutan keputusan yang sudah dinyatakan.
