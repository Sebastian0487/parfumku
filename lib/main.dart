import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/app.dart';
import 'features/home_widget/ui/widget_sync.dart';
import 'features/reminder/data/reminder_platform.dart';
import 'features/reminder/ui/reminder_sync.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');
  try {
    await HomeWidget.registerInteractivityCallback(widgetBackgroundCallback);
  } on Object catch (e) {
    debugPrint('home widget callback not registered: $e');
  }
  try {
    await initReminders();
  } on Object catch (e) {
    debugPrint('reminders not initialised: $e');
  }
  runApp(
    const ProviderScope(
      child: ReminderSync(child: WidgetSync(child: App())),
    ),
  );
}
