import 'package:flutter/material.dart';

import '../core/widgets/empty_state.dart';

class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const EmptyState(message: 'Segera hadir'),
    );
  }
}
