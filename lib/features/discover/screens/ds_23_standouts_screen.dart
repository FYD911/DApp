import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds23StandoutsScreen extends ConsumerStatefulWidget {
  const Ds23StandoutsScreen({super.key});
  @override
  ConsumerState<Ds23StandoutsScreen> createState() =>
      _Ds23StandoutsScreenState();
}

class _Ds23StandoutsScreenState extends ConsumerState<Ds23StandoutsScreen> {
  int _selected = 0;
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final (id, prompt, answer) = repo.standouts[_selected];
    final profile = repo.discoverProfile(id);
    return DiscoverPage(
      title: 'Standouts',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Standouts'),
          const DesignCopy("Today's most-liked prompts and photos for you."),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              children: [
                for (final (index, entry) in repo.standouts.indexed)
                  SizedBox(
                    width: 240,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => setState(() => _selected = index),
                      child: ProfilePhoto(
                        profile: repo.discoverProfile(entry.$1),
                        height: 300,
                        radius: 22,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          DesignPanel(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${profile.person.name} · $prompt',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.muted,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
                Text(
                  answer,
                  style: const TextStyle(fontSize: 16, letterSpacing: 0),
                ),
              ],
            ),
          ),
        ],
      ),
      footer: AppButton(
        'Priority interest',
        onPressed: () => context.push('/discover/ds-09?profile=$id'),
      ),
    );
  }
}
