import 'dart:io' show Platform;
import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/db/open_app_database.dart';
import '../../home_widget/data/widget_pusher.dart';
import '../../home_widget/data/widget_tap_handler.dart';
import '../../home_widget/domain/widget_rows.dart';
import '../../home_widget/ui/widget_sync.dart';
import '../domain/reminder_planner.dart';
import 'reminder_scheduler.dart';

const _channelId = 'reminder_daily';
const _channelName = 'Pengingat harian';
const _channelDescription = 'Saran parfum untuk hari ini';
const _statusIcon = 'ic_stat_parfumku';
const _useActionId = 'use_bottle';
const _fallbackZone = 'Asia/Jakarta';

final _plugin = FlutterLocalNotificationsPlugin();

class _AndroidReminders implements ReminderScheduler {
  @override
  bool get supported => Platform.isAndroid;

  @override
  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.requestNotificationsPermission() ?? true;
  }

  @override
  Future<void> replaceAll(List<PlannedReminder> plan) async {
    final pending = await _plugin.pendingNotificationRequests();
    for (final r in pending) {
      if (r.payload?.startsWith(kReminderPayloadPrefix) ?? false) {
        await _plugin.cancel(id: r.id);
      }
    }
    for (final r in plan) {
      await _plugin.zonedSchedule(
        id: r.id,
        scheduledDate: tz.TZDateTime.from(r.at, tz.local),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            icon: _statusIcon,
            styleInformation: BigTextStyleInformation(r.body),
            actions: r.bottleId == null
                ? null
                : const [AndroidNotificationAction(_useActionId, 'Pakai ini')],
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: r.title,
        body: r.body,
        payload: r.payload,
      );
    }
  }
}

ReminderScheduler createReminderScheduler() => _AndroidReminders();

Future<void> _initTimezone() async {
  tzdata.initializeTimeZones();
  String zone;
  try {
    zone = (await FlutterTimezone.getLocalTimezone()).identifier;
    tz.getLocation(zone);
  } on Object {
    zone = _fallbackZone;
  }
  tz.setLocalLocation(tz.getLocation(zone));
}

Future<void> initReminders() async {
  if (!Platform.isAndroid) return;
  await _initTimezone();
  await _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings(_statusIcon),
    ),
    onDidReceiveBackgroundNotificationResponse: reminderBackgroundResponse,
  );
}

/// Membatalkan notifikasi hari ini, dipanggil bila pemakaian sudah dicatat
/// dari luar aplikasi (widget).
Future<void> cancelTodayReminder() async {
  if (!Platform.isAndroid) return;
  try {
    DartPluginRegistrant.ensureInitialized();
    await _plugin.cancel(id: reminderIdFor(DateTime.now()));
  } on Object catch (e) {
    debugPrint('today reminder not cancelled: $e');
  }
}

/// Tombol "Pakai ini": dijalankan di isolate latar belakang, memakai jalur
/// yang sama dengan widget layar utama.
@pragma('vm:entry-point')
Future<void> reminderBackgroundResponse(NotificationResponse response) async {
  if (response.actionId != _useActionId) return;
  final bottleId = reminderBottleId(response.payload);
  if (bottleId == null) return;
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  final db = openAppDatabase();
  try {
    await handleWidgetTap(sprayUri(bottleId), db);
    await pushWidgetFromDatabase(db, HomeWidgetPusher());
  } finally {
    await db.close();
  }
}
