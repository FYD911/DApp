import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/demo_data.dart';
import '../../../data/repositories/mock_repository.dart';

class On14PreferencesScreen extends ConsumerWidget {
  const On14PreferencesScreen({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    String key,
    String title,
    List<String> options,
    String initial,
    bool strict,
  ) async {
    final result = await showModalBottomSheet<(String, bool)>(
      context: context,
      showDragHandle: true,
      builder: (_) => _PreferenceSheet(
        title: title,
        options: options,
        initial: initial,
        strict: strict,
      ),
    );
    if (!context.mounted || result == null) return;
    ref.read(onboardingProvider.notifier).save({
      'pref-$key': result.$1,
      'pref-$key-mode': result.$2 ? 'Strict' : 'Flexible',
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(onboardingProvider);
    return OnboardingScaffold(
      title: 'Preferences',
      footerBottom: 16,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Your preferences'),
          const DesignCopy(
            'Strict means never show me others. Flexible means show me close matches too.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final (key, title, choices, defaultStrict)
                  in onboardingPreferences)
                Builder(
                  builder: (_) {
                    final value = session['pref-$key'] ?? choices.first;
                    final mode =
                        session['pref-$key-mode'] ??
                        (defaultStrict ? 'Strict' : 'Flexible');
                    return DesignRow(
                      title: title,
                      subtitle: value,
                      trailing: DesignCopy(mode, size: 13),
                      onTap: () => _edit(
                        context,
                        ref,
                        key,
                        title,
                        choices,
                        value,
                        mode == 'Strict',
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Invite friends',
        onPressed: () {
          ref.read(onboardingProvider.notifier).save({
            for (final (key, _, choices, defaultStrict)
                in onboardingPreferences) ...{
              'pref-$key': session['pref-$key'] ?? choices.first,
              'pref-$key-mode':
                  session['pref-$key-mode'] ??
                  (defaultStrict ? 'Strict' : 'Flexible'),
            },
          });
          context.push('/onboarding/on-31');
        },
      ),
    );
  }
}

class _PreferenceSheet extends StatefulWidget {
  const _PreferenceSheet({
    required this.title,
    required this.options,
    required this.initial,
    required this.strict,
  });
  final String title;
  final List<String> options;
  final String initial;
  final bool strict;

  @override
  State<_PreferenceSheet> createState() => _PreferenceSheetState();
}

class _PreferenceSheetState extends State<_PreferenceSheet> {
  late String _value = widget.initial;
  late bool _strict = widget.strict;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          DesignHeading(widget.title, size: 24),
          for (final option in widget.options)
            DesignRadioCard(
              option,
              selected: _value == option,
              onTap: () => setState(() => _value = option),
            ),
          DesignRow(
            title: _strict ? 'Strict' : 'Flexible',
            subtitle: 'Tap to change matching mode',
            trailing: DesignSwitch(enabled: _strict),
            onTap: () => setState(() => _strict = !_strict),
          ),
          AppButton(
            'Save',
            onPressed: () => Navigator.pop(context, (_value, _strict)),
          ),
        ],
      ),
    ),
  );
}
