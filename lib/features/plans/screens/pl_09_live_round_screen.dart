import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../plan_widgets.dart';

class Pl09LiveRoundScreen extends StatefulWidget {
  const Pl09LiveRoundScreen({super.key});
  @override
  State<Pl09LiveRoundScreen> createState() => _Pl09LiveRoundScreenState();
}

class _Pl09LiveRoundScreenState extends State<Pl09LiveRoundScreen> {
  bool _voice = true;
  bool? _yes;

  late final Timer _timer;
  int _seconds = 192;

  String get _time =>
      '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _seconds--);
      if (_seconds == 0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Live voice round",
    body: ScreenColumn(
      children: [
        DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 8.5,
            children: [
              const Text(
                'Round 2 of 4',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: designPink,
                ),
              ),
              Text(
                _time,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                  height: 1.15,
                ),
              ),
              PlanChoices(
                const ['Voice', 'Text'],
                selected: {_voice ? 'Voice' : 'Text'},
                onSelect: (value) => setState(() => _voice = value == 'Voice'),
              ),
            ],
          ),
        ),
        const Column(
          spacing: 8,
          children: [
            DiscoverInitial(
              'O',
              size: 120,
              fontSize: 48,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.hot, AppColors.rich],
              ),
            ),
            DesignHeading('Omar, 32', size: 18, align: TextAlign.center),
            DesignCopy(
              'Photo reveals after you both say yes',
              align: TextAlign.center,
              size: 13,
            ),
          ],
        ),
        PlanChoices(
          const ['Yes', 'No'],
          selected: {_yes == false ? 'No' : 'Yes'},
          onSelect: (value) => setState(() => _yes = value == 'Yes'),
        ),
        if (_yes != null)
          DesignCopy(
            _yes!
                ? 'Your yes is saved. Waiting for Omar.'
                : 'Your choice is saved.',
            align: TextAlign.center,
            size: 13,
          ),
      ],
    ),
    footer: AppButton(
      'Leave live round?',
      onPressed: () async {
        final leave = await confirmChatAction(
          context,
          'Leave live round?',
          'Leave this round and review your connections?',
          'Leave',
        );
        if (leave && context.mounted) context.push('/plans/pl-16');
      },
    ),
  );
}
