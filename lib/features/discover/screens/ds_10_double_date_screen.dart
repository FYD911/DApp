import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds10DoubleDateScreen extends ConsumerStatefulWidget {
  const Ds10DoubleDateScreen({super.key});

  @override
  ConsumerState<Ds10DoubleDateScreen> createState() =>
      _Ds10DoubleDateScreenState();
}

class _Ds10DoubleDateScreenState extends ConsumerState<Ds10DoubleDateScreen> {
  String? _activity;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final companion = repo.discoverProfile(repo.doubleDatePartnerId);
    final pair = repo.doubleDatePairIds.map(repo.discoverProfile).toList();
    final pairNames = pair.map((profile) => profile.person.name).join(' and ');
    return DiscoverPage(
      title: 'Pair or group introductions',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Double Date'),
          DesignCopy(
            'You and ${companion.person.name} as a pair, meeting another pair.',
          ),
          Row(
            spacing: 8,
            children: [
              for (final profile in pair)
                Expanded(
                  child: ProfilePhoto(
                    profile: profile,
                    height: 200,
                    radius: 20,
                  ),
                ),
            ],
          ),
          DesignRow(
            title: pairNames,
            subtitle: 'Collingwood · both verified',
            onTap: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              builder: (context) => SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final profile in pair)
                      ListTile(
                        title: Text(profile.nameAndAge),
                        subtitle: Text(profile.location),
                        onTap: () {
                          Navigator.pop(context);
                          openDiscoverProfile(this.context, profile);
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final activity in repo.doubleDateActivities)
                DesignPill(
                  activity,
                  selected: _activity == activity,
                  onPressed: () => setState(() => _activity = activity),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Squad centre',
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Squad centre'),
            content: Text(
              'You and ${companion.person.name} · $pairNames${_activity == null ? '' : '\n$_activity'}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  this.context.go(MainTab.plans.path);
                },
                child: const Text('View plans'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
