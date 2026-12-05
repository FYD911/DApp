import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../discover_widgets.dart';

class Ds13OutOfLikesScreen extends StatefulWidget {
  const Ds13OutOfLikesScreen({super.key});

  @override
  State<Ds13OutOfLikesScreen> createState() => _Ds13OutOfLikesScreenState();
}

class _Ds13OutOfLikesScreenState extends State<Ds13OutOfLikesScreen> {
  static const _wait = Duration(hours: 7, minutes: 42, seconds: 10);
  late final DateTime _expires = DateTime.now().add(_wait);
  Timer? _timer;
  Duration _remaining = _wait;

  @override
  void initState() {
    super.initState();
    final expires = _expires;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = expires.difference(DateTime.now());
      setState(
        () => _remaining = remaining.isNegative ? Duration.zero : remaining,
      );
      if (_remaining == Duration.zero) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showPlus() => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Get Plus'),
      content: const Text(
        'Plus includes unlimited likes. Purchases are unavailable in this demo.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final seconds = (_remaining.inMilliseconds / 1000).ceil();
    final display = [
      seconds ~/ 3600,
      seconds ~/ 60 % 60,
      seconds % 60,
    ].map((value) => value.toString().padLeft(2, '0')).join(':');
    return DiscoverPage(
      title: 'Out of likes',
      hasHeroIcon: true,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignStatusHero(
            icon: 'likes-empty',
            title: 'You are out of likes',
            detail: 'More likes in',
          ),
          Text(
            display,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.hot,
              fontSize: 40,
              height: 1.2,
              fontWeight: FontWeight.w800,
              fontVariations: [FontVariation('wght', 800)],
              letterSpacing: 0,
            ),
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                icon: 'likes-plus',
                title: 'Get Plus',
                subtitle: 'Unlimited likes',
                onTap: _showPlus,
              ),
              DesignRow(
                icon: 'likes-wait',
                title: 'Wait for tomorrow',
                subtitle: 'Your Daily Picks still work',
                onTap: () => context.push('/discover/ds-02'),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton('Feature paywall', onPressed: _showPlus),
    );
  }
}
