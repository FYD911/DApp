import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';

class St16PauseDeleteScreen extends ConsumerStatefulWidget {
  const St16PauseDeleteScreen({super.key});
  @override
  ConsumerState<St16PauseDeleteScreen> createState() =>
      _St16PauseDeleteScreenState();
}

class _St16PauseDeleteScreenState extends ConsumerState<St16PauseDeleteScreen> {
  final _away = TextEditingController();
  String _action = 'Snooze';
  @override
  void initState() {
    super.initState();
    _away.text = ref.read(settingsChoiceProvider)['Away status'] ?? '';
  }

  @override
  void dispose() {
    _away.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deletion = ref.watch(settingsDeletionProvider);
    final snoozed = ref.watch(settingsSnoozedProvider);
    return SettingsPage(
      title: 'Pause or delete',
      body: ScreenColumn(
        children: [
          const DesignHeading('Take a break or leave'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (label, detail) in [
                (
                  'Snooze',
                  snoozed
                      ? 'Snoozed for 1 week'
                      : 'Hidden for 1 week, chats stay',
                ),
                ('Pause a zone', ''),
                ('Delete my account', deletion ? 'Demo request pending' : ''),
              ])
                DesignRadioCard(
                  label,
                  detail: detail.isEmpty ? null : detail,
                  selected: _action == label,
                  onTap: () => setState(() => _action = label),
                ),
            ],
          ),
          DesignField(
            label: 'Away status for matches',
            hint: 'Travelling, back soon',
            controller: _away,
          ),
          const DesignCopy(
            'Deleting? You have 30 days to come back.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Delete account confirm',
        onPressed: () async {
          ref
              .read(settingsChoiceProvider.notifier)
              .update((items) => {...items, 'Away status': _away.text.trim()});
          if (_action == 'Pause a zone') {
            final result = await openDesignSheet(context, 27);
            if (mounted && result?.confirmed == true) {
              ref
                  .read(settingsZonesProvider.notifier)
                  .update((zones) => {...zones, 'Dating': 'Paused'});
              context.push('/settings/st-03');
            }
            return;
          }
          if (_action == 'Snooze') {
            if (await confirmChatAction(
                  context,
                  'Snooze profile?',
                  'Hide your demo profile for a week?',
                  'Snooze',
                ) &&
                mounted) {
              ref.read(settingsSnoozedProvider.notifier).state = true;
              context.go('/profile/pr-01');
            }
            return;
          }
          final result = await openDesignSheet(context, 28);
          if (mounted && result?.confirmed == true) {
            ref.read(settingsDeletionProvider.notifier).state = true;
            context.push('/settings/st-11');
          }
        },
      ),
    );
  }
}
