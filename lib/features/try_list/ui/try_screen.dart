import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ideas_tab.dart';
import 'try_list_tab.dart';
import 'try_providers.dart';

class TryScreen extends ConsumerWidget {
  const TryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(tryItemsProvider).value?.length ?? 0;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Coba'),
          bottom: TabBar(
            tabs: [
              const Tab(text: 'Ide untuk dicoba'),
              Tab(text: 'Mau dicoba ($count)'),
            ],
          ),
        ),
        body: const TabBarView(children: [IdeasTab(), TryListTab()]),
      ),
    );
  }
}
