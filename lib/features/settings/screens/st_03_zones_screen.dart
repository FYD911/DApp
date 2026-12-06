import 'package:flutter/material.dart';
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
    if (await confirmChatAction(
          context,
          '$action $zone?',
          'Update this zone for your demo profile. ',
          action,
        ) &&
        mounted) {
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
            gap: 10,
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
              const SettingsLink(
                'Marriage profile',
                '',
                '/profile/pr-02?zone=Marriage',
              ),
              const SettingsDemoRow(
                'Pick a new admin before leaving a group',
                '',
                'Admins can hand over their group to another member before leaving.',
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Pause zone confirm',
        onPressed: () {
          final active = zones.entries.where(
            (entry) => entry.value == 'Active',
          );
          if (active.isEmpty) {
            showChatNotice(context, 'Zones', 'All joined zones are paused.');
            return;
          }
          _change(
            zones[_activeZone] == 'Active' ? _activeZone : active.first.key,
          );
        },
      ),
    );
  }
}
