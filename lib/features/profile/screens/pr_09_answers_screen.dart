import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr09AnswersScreen extends ConsumerWidget {
  const Pr09AnswersScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visibility = ref.watch(profileVisibilityProvider);
    return ProfilePage(
      title: 'My answers',
      body: ScreenColumn(
        children: [
          const DesignHeading('My answers'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (label, value, initial) in const [
                ('Do you want children?', 'Yes · very important', 'Matches'),
                ('How often do you go out?', 'Weekends · somewhat', 'Public'),
                (
                  'Faith in daily life?',
                  'Important · very important',
                  'Private',
                ),
              ])
                ProfileValueRow(
                  label,
                  value,
                  visibility: visibility[label] ?? initial,
                  onTap: () async {
                    final next = await pickProfileValue(
                      context,
                      'Who can see this answer?',
                      const ['Matches', 'Public', 'Private'],
                    );
                    if (context.mounted && next != null)
                      ref
                          .read(profileVisibilityProvider.notifier)
                          .update((values) => {...values, label: next});
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Personality explorer',
        onPressed: () => context.push('/profile/pr-04'),
      ),
    );
  }
}
