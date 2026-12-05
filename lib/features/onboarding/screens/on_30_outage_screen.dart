import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';

class On30OutageScreen extends StatefulWidget {
  const On30OutageScreen({super.key});

  @override
  State<On30OutageScreen> createState() => _On30OutageScreenState();
}

class _On30OutageScreenState extends State<On30OutageScreen> {
  int _seconds = 24;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) setState(() => _seconds--);
      if (_seconds == 0 && ModalRoute.of(context)?.isCurrent == true) _retry();
    });
  }

  void _retry() {
    _timer?.cancel();
    context.pushReplacement('/onboarding/on-29');
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showOffline() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Offline'),
        content: const Text('Check your internet connection and try again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _retry();
            },
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    hasHeroIcon: true,
    title: 'Service outage',
    body: Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignStatusHero(
          icon: 'on-30-status',
          title: 'We are having trouble',
          detail: 'Something on our side is down. Your data is safe.',
        ),
        Column(
          spacing: 12,
          children: [
            Text(
              '0:${_seconds.toString().padLeft(2, '0')}',
              style: const TextStyle(
                fontSize: 36,
                height: 1.2,
                fontVariations: [FontVariation('wght', 800)],
                fontWeight: FontWeight.w800,
                color: AppColors.hot,
              ),
            ),
            const DesignCopy('Trying again automatically', size: 13),
          ],
        ),
      ],
    ),
    footer: AppButton('Show: Offline', onPressed: _showOffline),
  );
}
