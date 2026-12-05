import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_widgets.dart';

class Ds18CrossedPathsScreen extends ConsumerWidget {
  const Ds18CrossedPathsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    return DiscoverPage(
      title: 'Crossed paths',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignNotice(
            'crossed-paths',
            'Crossed paths is on. Weekly drop every Monday.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final (id, detail, day) in repo.crossedPaths)
                _CrossedPathRow(id: id, detail: detail, day: day),
            ],
          ),
          const DesignCopy('We never show exact places or times.', size: 13),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(discoverHome)),
    );
  }
}

class _CrossedPathRow extends ConsumerWidget {
  const _CrossedPathRow({
    required this.id,
    required this.detail,
    required this.day,
  });
  final String id;
  final String detail;
  final String day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(mockRepositoryProvider).discoverProfile(id);
    return DesignRow(
      title: profile.nameAndAge,
      minHeight: 66,
      subtitle: detail,
      trailing: DesignCopy(day, size: 13),
      leading: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.rich, AppColors.deepPurple],
          ),
        ),
        child: Text(
          profile.person.name[0],
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            letterSpacing: 0,
          ),
        ),
      ),
      onTap: () => openDiscoverProfile(context, profile),
    );
  }
}
