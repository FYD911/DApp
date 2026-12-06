import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';

class St03ZonesScreen extends ConsumerStatefulWidget {
  const St03ZonesScreen({super.key});
  @override
  ConsumerState<St03ZonesScreen> createState() => _St03ZonesScreenState();
}

class _St03ZonesScreenState extends ConsumerState<St03ZonesScreen> {
  String _activeZone = 'Dating';
  Future<void> _change(String zone) async {
    final state = ref.read(settingsZonesProvider)[zone];
    final action = state == 'Active' ? 'Pause' : 'Join';
    final confirmed = action == 'Pause'
        ? (await openDesignSheet(
                context,
                27,
                title: 'Pause $zone?',
              ))?.confirmed ==
              true
        : await confirmChatAction(
            context,
            'Join $zone?',
            'Make this zone active for your demo profile.',
            'Join',
          );
    if (confirmed && mounted) {
      ref
          .read(settingsZonesProvider.notifier)
          .update(
            (zones) => {
              ...zones,
              zone: action == 'Pause' ? 'Paused' : 'Active',
            },
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final zones = ref.watch(settingsZonesProvider);
    return SettingsPage(
      stackedFooter: true,
      title: 'Zones',
      footerBand: true,
      body: ScreenColumn(
        children: [
          const DesignHeading('Zones'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final entry in zones.entries)
                DesignRow(
                  title: entry.key,
                  subtitle: entry.value,
                  trailing: DesignCopy(
                    entry.value == 'Active' ? 'Pause' : 'Join',
                    size: 13,
                  ),
                  onTap: () {
                    if (entry.value == 'Active') _activeZone = entry.key;
                    _change(entry.key);
                  },
                ),
            ],
          ),
        ],
      ),
      footer: ScreenColumn(
        gap: 8,
        children: [
          AppButton(
            'Marriage profile',

            onPressed: () => context.push('/marriage/mr-01'),
          ),
          AppButton(
            'Pick a new admin before leaving a\ngroup',
            primary: false,
            outlined: true,
            minHeight: 52,
            leftAligned: true,
            onPressed: () => showChatNotice(
              context,
              'Pick a new admin',
              'Admins can hand over their group to another member before leaving.',
            ),
          ),
          AppButton(
            'Pause zone confirm',
            primary: false,
            outlined: true,
            minHeight: 52,
            onPressed: () {
              final active = zones.entries.where(
                (entry) => entry.value == 'Active',
              );
              if (active.isEmpty) {
                showChatNotice(
                  context,
                  'Zones',
                  'All joined zones are paused.',
                );
                return;
              }
              _change(
                zones[_activeZone] == 'Active' ? _activeZone : active.first.key,
              );
            },
          ),
        ],
      ),
    );
  }
}
