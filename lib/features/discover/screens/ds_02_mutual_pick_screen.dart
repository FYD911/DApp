import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds02MutualPickScreen extends ConsumerStatefulWidget {
  const Ds02MutualPickScreen({super.key});

  @override
  ConsumerState<Ds02MutualPickScreen> createState() =>
      _Ds02MutualPickScreenState();
}

class _Ds02MutualPickScreenState extends ConsumerState<Ds02MutualPickScreen> {
  late final DateTime _expiresAt;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _expiresAt = DateTime.now().add(
      ref.read(mockRepositoryProvider).mutualPickDuration,
    );
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {});
      if (DateTime.now().isAfter(_expiresAt)) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get _countdown {
    final seconds =
        (_expiresAt.difference(DateTime.now()).inMilliseconds / 1000)
            .ceil()
            .clamp(0, 24 * 3600);
    return [
      seconds ~/ 3600,
      seconds ~/ 60 % 60,
      seconds % 60,
    ].map((value) => value.toString().padLeft(2, '0')).join(':');
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final people = [
      for (final id in repo.mutualPickIds)
        repo.discoverProfiles.firstWhere((profile) => profile.person.id == id),
    ];
    return DiscoverPage(
      title: 'Mutual Pick',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 8,
            children: [
              for (final profile in people)
                Expanded(
                  child: ProfilePhoto(
                    profile: profile,
                    height: 240,
                    radius: 20,
                  ),
                ),
            ],
          ),
          const DesignHeading("You're each other's pick today"),
          DesignCopy(
            '${people.first.person.name} picked you too. ${repo.mutualPickReason}',
          ),
          DesignPanel(
            strong: true,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Time left',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  _countdown,
                  style: const TextStyle(
                    color: AppColors.hot,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      footer: AppButton(
        'Slow Mode',
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Slow Mode'),
            content: Text(
              'Take your time getting to know ${people.first.person.name}.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  openDiscoverProfile(this.context, people.first);
                },
                child: const Text('View profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
