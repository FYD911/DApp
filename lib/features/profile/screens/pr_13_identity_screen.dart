import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr13IdentityScreen extends ConsumerWidget {
  const Pr13IdentityScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final changed = ref.watch(profileDateChangeProvider);
    final date = changed == null
        ? '14 Mar 1997'
        : MaterialLocalizations.of(context).formatCompactDate(changed);
    return ProfilePage(
      title: 'Identity editor',
      body: ScreenColumn(
        children: [
          const DesignHeading('Identity'),
          ScreenColumn(
            gap: 10,
            children: [
              const ProfileEditableRow(
                'Gender',
                'Woman',
                defaultVisibility: 'Shown',
                visibilityOptions: ['Shown', 'Hidden'],
              ),
              const ProfileEditableRow(
                'Orientation',
                'Straight',
                defaultVisibility: 'Hidden',
                visibilityOptions: ['Shown', 'Hidden'],
              ),
              const ProfileEditableRow(
                'Pronouns',
                'she/her',
                defaultVisibility: 'Shown',
                visibilityOptions: ['Shown', 'Hidden'],
              ),
              ProfileValueRow(
                'Birth date',
                date,
                visibility: changed == null ? 'Change once' : 'Changed',
                onTap: changed == null
                    ? () async {
                        final today = DateTime.now();
                        final next = await showDatePicker(
                          context: context,
                          initialDate: DateTime(1997, 3, 14),
                          firstDate: DateTime(1900),
                          lastDate: DateTime(
                            today.year - 18,
                            today.month,
                            today.day,
                          ),
                        );
                        if (context.mounted && next != null)
                          ref.read(profileDateChangeProvider.notifier).state =
                              next;
                      }
                    : null,
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Basics and lifestyle editor',
        onPressed: () => context.push('/profile/pr-14'),
      ),
    );
  }
}
