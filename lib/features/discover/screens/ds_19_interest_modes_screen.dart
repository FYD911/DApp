import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds19InterestModesScreen extends ConsumerWidget {
  const Ds19InterestModesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modes = ref.watch(mockRepositoryProvider).interestModes;
    final selected = ref.watch(interestModeProvider);
    return DiscoverPage(
      title: 'Interest modes',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Interest modes'),
          const DesignCopy('Swipe with one shared interest on top.'),
          Column(
            spacing: 8,
            children: [
              for (final (name, detail, icon) in modes)
                DesignRow(
                  title: name,
                  subtitle: detail,
                  icon: icon,
                  onTap: () =>
                      ref.read(interestModeProvider.notifier).state = name,
                  trailing: selected == name
                      ? const Icon(Icons.check_rounded)
                      : null,
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Modes compatibility sheet',
        onPressed: () => openDesignSheet(context, 46),
      ),
    );
  }
}
