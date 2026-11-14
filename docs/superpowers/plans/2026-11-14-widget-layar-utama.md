# Tahap 4 — Widget layar utama Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Widget Android 4×2 berisi 3 parfum "Semprot cepat"; tap nama = +1 semprot tercatat di latar belakang.

**Architecture:** Logika Dart murni membangun baris widget dan mengurai URI tap. Aplikasi mengirim ringkasan ke widget lewat `home_widget` (SharedPreferences) setiap data berubah. Tap memicu `HomeWidgetBackgroundIntent` → callback Dart di latar belakang yang membuka DB, mencatat 1 semprot, dan mengirim ulang ringkasan. Bagian native: `ParfumWidgetProvider` (Kotlin) + layout XML.

**Spec:** `docs/product/changes/2026-11-14-widget-layar-utama.md` (Status: Disetujui, pilihan A).

## Global Constraints

- Paket baru hanya `home_widget` (0.10.0). **Tidak build APK**; verifikasi = `flutter analyze` + `flutter test`. Bagian native diuji pemohon di emulator.
- URI tap: `parfumku://spray?bottle=<bottleId>`. Kunci data widget: `count`, `row{i}_id`, `row{i}_name`, `row{i}_today` (i = 0..2).
- Provider Android: `com.example.parfum_application_1.ParfumWidgetProvider`.
- Panggilan `home_widget` dibungkus try/catch (di test tidak ada plugin native).
- Commit diakhiri `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`.

## Review Focus

1. **Tap pada botol yang sudah habis/terjual/dihapus** (widget belum sempat diperbarui) → tidak mencatat apa pun, tidak crash. Test di Task 1.
2. **URI rusak / tanpa bottle** → diabaikan. Test di Task 1.
3. **"hari ini N×"** hanya menghitung semprot tanggal hari ini. Test di Task 1.
4. **Koleksi kosong** → `count = 0` (widget menampilkan ajakan). Test di Task 1.
5. **Plugin tidak tersedia** (test/platform lain) → aplikasi tetap jalan. Test di Task 2.

---

### Task 1: Logika widget (Dart murni + handler tap)

**Files:** Create `lib/features/home_widget/domain/widget_rows.dart`, `lib/features/home_widget/data/widget_tap_handler.dart` · Test `test/features/home_widget/widget_rows_test.dart`, `test/features/home_widget/widget_tap_handler_test.dart`

**Interfaces (Produces):**
- `class WidgetRow { final int bottleId; final String name; final int todaySprays; }`
- `List<WidgetRow> buildWidgetRows({required List<BottleSnapshot> bottles, required List<UsageEntryWithBottle> last30Days, required DateTime now, int limit = 3})` — urutan `quickSprayOrder`.
- `Map<String, Object> widgetData(List<WidgetRow> rows)` — kunci di Global Constraints.
- `Uri sprayUri(int bottleId)`, `int? bottleIdFromUri(Uri? uri)`.
- `Future<bool> handleWidgetTap(Uri? uri, AppDatabase db)` — `true` bila 1 semprot tercatat (hanya botol aktif).

- [ ] **Step 1: Test gagal:** baris maks 3, urut pemakaian; `todaySprays` hanya hari ini; botol `sold` tidak muncul; `widgetData([])` → `{'count': 0}`; `bottleIdFromUri(Uri.parse('parfumku://spray?bottle=7')) == 7`, URI lain/null → null; `handleWidgetTap` pada botol aktif menambah 1 log (sprays 1), pada botol `empty` atau id tak dikenal → `false` tanpa log.
- [ ] **Step 2:** FAIL. **Step 3:** Implementasi. **Step 4:** PASS. Commit `feat: home widget rows and tap handler`.

---

### Task 2: Sinkronisasi + callback latar belakang

**Files:** Create `lib/features/home_widget/data/widget_pusher.dart`, `lib/features/home_widget/ui/widget_sync.dart` · Modify `lib/main.dart` (daftarkan callback), `lib/app/app.dart` (bungkus dengan `WidgetSync`) · Test `test/features/home_widget/widget_sync_test.dart`

**Interfaces:**
- `abstract class WidgetPusher { Future<void> push(Map<String, Object> data); }`, `class HomeWidgetPusher implements WidgetPusher` (saveWidgetData per kunci + `updateWidget(qualifiedAndroidName: ...)`, semua dalam try/catch).
- `final widgetPusherProvider = Provider<WidgetPusher>((_) => HomeWidgetPusher())`.
- `class WidgetSync extends ConsumerWidget { child }` — `ref.listen` pada `bottleSnapshotsProvider` & `recentUsageProvider`; setiap perubahan → `push(widgetData(buildWidgetRows(...)))`.
- `@pragma('vm:entry-point') Future<void> widgetBackgroundCallback(Uri? uri)` di `widget_sync.dart`: buka `AppDatabase(driftDatabase(name: 'parfum'))`, `handleWidgetTap`, bangun ulang baris, push, tutup DB.

- [ ] **Step 1: Test gagal:** dengan `widgetPusherProvider` di-override pencatat palsu, memompa `WidgetSync` + DB in-memory berisi 1 parfum lalu mencatat semprot → pencatat menerima data dengan `row0_name` = nama parfum dan `row0_today` bertambah; `HomeWidgetPusher().push(...)` di lingkungan test tidak melempar error.
- [ ] **Step 2:** FAIL. **Step 3:** Implementasi. **Step 4:** seluruh suite hijau. Commit `feat: sync home widget and background tap`.

---

### Task 3: Native Android + penutup

**Files:** Create `android/app/src/main/kotlin/com/example/parfum_application_1/ParfumWidgetProvider.kt`, `android/app/src/main/res/layout/parfum_widget.xml`, `android/app/src/main/res/xml/parfum_widget_info.xml`, `android/app/src/main/res/drawable/parfum_widget_background.xml` · Modify `android/app/src/main/AndroidManifest.xml` (receiver provider + `HomeWidgetBackgroundReceiver`), `android/app/src/main/res/values/strings.xml` bila perlu, PRD Bagian 9

- [ ] **Step 1:** Provider: untuk tiap id widget, baca `count`/`row{i}_*` dari `widgetData`; baris i tampil "nama · hari ini N×" dengan `setOnClickPendingIntent(HomeWidgetBackgroundIntent.getBroadcast(context, Uri.parse("parfumku://spray?bottle=<id>")))`; judul "Parfumku" membuka aplikasi (`HomeWidgetLaunchIntent.getActivity`); `count = 0` → teks "Tambah parfum di aplikasi". Ukuran min 4×2 (`minWidth` 250dp, `minHeight` 110dp), `updatePeriodMillis` 0.
- [ ] **Step 2:** `flutter analyze` bersih, `flutter test` hijau. **Tanpa build APK** — kompilasi Kotlin dan tampilan diverifikasi pemohon saat `flutter run` di emulator.
- [ ] **Step 3:** Isi Bagian 9 PRD (Status `Dikerjakan`, catat bahwa native belum terverifikasi). Commit `feat: android home widget`.
