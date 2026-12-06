import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr11CoachSessionScreen extends ConsumerStatefulWidget {
  const Pr11CoachSessionScreen({super.key});
  @override
  ConsumerState<Pr11CoachSessionScreen> createState() =>
      _Pr11CoachSessionScreenState();
}

class _Pr11CoachSessionScreenState
    extends ConsumerState<Pr11CoachSessionScreen> {
  final _feedback = <String, String>{};
  @override
  Widget build(BuildContext context) {
    final coach = ref.watch(profileCoachProvider);
    return ProfilePage(
      title: 'Coach session',
      body: ScreenColumn(
        children: [
          DesignHeading('Session with $coach'),
          for (final tip in const [
            'Move your hiking photo to first.',
            'Shorten your bio to 3 lines.',
          ])
            DesignPanel(
              child: ScreenColumn(
                gap: 10,
                children: [
                  Text(tip),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final answer in ['Accept', 'Reject'])
                        DesignPill(
                          answer,
                          selected: _feedback[tip] == answer,
                          primary: answer == 'Accept',
                          onPressed: () =>
                              setState(() => _feedback[tip] = answer),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(profileHome)),
    );
  }
}
