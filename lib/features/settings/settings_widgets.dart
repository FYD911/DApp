import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';
import '../chats/chat_widgets.dart';
import '../profile/profile_widgets.dart';
import 'settings_session.dart';

const settingsHome = '/settings/st-01';

class SettingsPage extends DiscoverPage {
  const SettingsPage({
    required super.title,
    required super.body,
    super.footer,
    super.stackedFooter,
    super.footerBand,
    super.footerLift = 2,
    super.key,
  });
}

class SettingsLink extends StatelessWidget {
  const SettingsLink(this.label, this.detail, this.route, {super.key});
  final String label, detail, route;

  @override
  Widget build(BuildContext context) => DesignRow(
    title: label,
    subtitle: detail,
    onTap: () => context.push(route),
  );
}

class SettingsToggle extends ConsumerWidget {
  const SettingsToggle(
    this.label, {
    required this.initial,
    this.subtitle = '',
    this.preference,
    this.greyOff = false,
    this.darkOnKnob = false,
    super.key,
  });

  final String label, subtitle;
  final String? preference;
  final bool initial;
  final bool greyOff;
  final bool darkOnKnob;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = preference ?? label;
    return ChatToggle(
      label,
      subtitle: subtitle,
      greyOff: greyOff,
      darkOnKnob: darkOnKnob,
      value: ref.watch(settingsToggleProvider)[key] ?? initial,
      onChanged: (value) => ref
          .read(settingsToggleProvider.notifier)
          .update((items) => {...items, key: value}),
    );
  }
}

class SettingsChoice extends ConsumerWidget {
  const SettingsChoice(this.label, this.initial, this.options, {super.key});

  final String label, initial;
  final List<String> options;

  @override
  Widget build(BuildContext context, WidgetRef ref) => DesignRow(
    title: label,
    subtitle: ref.watch(settingsChoiceProvider)[label] ?? initial,
    onTap: () async {
      final value = await pickProfileValue(context, label, options);
      if (context.mounted && value != null) {
        ref
            .read(settingsChoiceProvider.notifier)
            .update((items) => {...items, label: value});
      }
    },
  );
}

class SettingsDemoRow extends StatelessWidget {
  const SettingsDemoRow(this.label, this.detail, this.message, {super.key});

  final String label, detail, message;

  @override
  Widget build(BuildContext context) => DesignRow(
    title: label,
    subtitle: detail,
    onTap: () => showChatNotice(context, label, message),
  );
}
