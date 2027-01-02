import '../domain/reminder_planner.dart';

abstract class ReminderScheduler {
  bool get supported;

  /// Minta izin notifikasi; true bila diberikan (atau tidak perlu).
  Future<bool> requestPermission();

  /// Batalkan semua pengingat lama, lalu jadwalkan [plan]. Daftar kosong =
  /// matikan semua pengingat.
  Future<void> replaceAll(List<PlannedReminder> plan);
}
