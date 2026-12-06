import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr07CoachBookingScreen extends ConsumerStatefulWidget {
  const Pr07CoachBookingScreen({super.key});
  @override
  ConsumerState<Pr07CoachBookingScreen> createState() =>
      _Pr07CoachBookingScreenState();
}

class _Pr07CoachBookingScreenState
    extends ConsumerState<Pr07CoachBookingScreen> {
  late String _coach = ref.read(profileCoachProvider);
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: 'Coach booking',
    body: ScreenColumn(
      children: [
        const DesignHeading('Book a coach'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, topic, time) in const [
              ('Sarah', 'profile and photos', 'Tue 10 Dec, 6 pm'),
              ('James', 'first dates', 'Thu 12 Dec, 7 pm'),
            ])
              DesignRadioCard(
                '$name · $topic',
                detail: time,
                selected: _coach == name,
                onTap: () => setState(() => _coach = name),
              ),
          ],
        ),
        const DesignCopy(r'45 minutes · A$[PRICE]', size: 13),
      ],
    ),
    footer: AppButton(
      'Coach session',
      onPressed: () {
        ref.read(profileCoachProvider.notifier).state = _coach;
        context.push('/profile/pr-11');
      },
    ),
  );
}
