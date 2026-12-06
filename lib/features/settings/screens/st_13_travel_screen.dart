import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';
import '../../profile/profile_widgets.dart';

class St13TravelScreen extends ConsumerWidget {
  const St13TravelScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected =
        ref.watch(settingsChoiceProvider)['Travel city'] ?? 'Sydney';
    return SettingsPage(
      title: 'Travel and global mode',
      body: ScreenColumn(
        children: [
          const DesignHeading('Travel'),
          ScreenColumn(
            gap: 10,
            children: [
              DesignRow(
                title: 'Browse in $selected',
                subtitle: 'From 10 to 14 Dec',
                onTap: () async {
                  final city = await pickProfileValue(
                    context,
                    'Travel city',
                    const ['Sydney', 'Melbourne', 'Brisbane'],
                  );
                  if (context.mounted && city != null)
                    ref
                        .read(settingsChoiceProvider.notifier)
                        .update((items) => {...items, 'Travel city': city});
                },
              ),
              const SettingsToggle(
                'Global mode',
                subtitle: 'Show me people anywhere',
                initial: false,
              ),
              const SettingsChoice('Languages', 'English, Urdu', [
                'English, Urdu',
                'English',
                'Urdu',
              ]),
            ],
          ),
          const DesignCopy(
            'You can change location 3 times a month.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
    );
  }
}
