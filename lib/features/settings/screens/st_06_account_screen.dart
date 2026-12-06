import '../../../data/repositories/mock_repository.dart';
import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../settings_session.dart';

class St06AccountScreen extends ConsumerWidget {
  const St06AccountScreen({super.key});
  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    String label,
    String initial,
  ) async {
    final value = await editDesignText(
      context,
      title: label,
      initialValue: initial,
    );
    if (context.mounted && value != null && value.isNotEmpty) {
      ref
          .read(settingsChoiceProvider.notifier)
          .update((items) => {...items, label: value});
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(settingsChoiceProvider);
    final phone = data['Phone'] ?? '+61 412 *** 678',
        email = data['Email'] ?? 'zara@…';
    return SettingsPage(
      title: 'Account',
      body: ScreenColumn(
        children: [
          const DesignHeading('Account'),
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                title: 'Phone',
                subtitle: phone,
                onTap: () => _edit(context, ref, 'Phone', phone),
              ),
              DesignRow(
                title: 'Email',
                subtitle: email,
                trailing: DesignCopy(
                  data['Email'] == null ? 'Verified' : 'Demo update',
                  size: 13,
                ),
                onTap: () => _edit(context, ref, 'Email', email),
              ),
              const SettingsLink(
                'Active sessions',
                '2 devices',
                '/settings/st-14',
              ),
              DesignRow(
                title: 'Log out',
                subtitle: '',
                onTap: () async {
                  final result = await openDesignSheet(context, 29);
                  if (context.mounted && result?.confirmed == true) {
                    ref.read(onboardingProvider.notifier).reset();
                    context.go('/onboarding/on-01');
                  }
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Login and security',
        onPressed: () => context.push('/settings/st-14'),
      ),
    );
  }
}
