import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

const kWidgetProviderClass =
    'com.example.parfum_application_1.ParfumWidgetProvider';

abstract class WidgetPusher {
  Future<void> push(Map<String, Object> data);
}

class HomeWidgetPusher implements WidgetPusher {
  @override
  Future<void> push(Map<String, Object> data) async {
    try {
      for (final e in data.entries) {
        await HomeWidget.saveWidgetData<Object>(e.key, e.value);
      }
      await HomeWidget.updateWidget(qualifiedAndroidName: kWidgetProviderClass);
    } on Object catch (e) {
      debugPrint('home widget not available: $e');
    }
  }
}

final widgetPusherProvider = Provider<WidgetPusher>((_) => HomeWidgetPusher());
