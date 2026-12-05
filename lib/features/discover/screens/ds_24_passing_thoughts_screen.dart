import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds24PassingThoughtsScreen extends ConsumerWidget {
  const Ds24PassingThoughtsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final own = ref.watch(passingThoughtProvider);
    return DiscoverPage(
      title: 'Passing Thoughts feed',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          const DesignHeading('Passing Thoughts'),
          if (own != null && own.isCurrent)
            _ThoughtCard(
              'You',
              own.text,
              image: own.image == null
                  ? null
                  : Image.memory(own.image!, height: 140, fit: BoxFit.cover),
            ),
          for (final (id, text) in repo.passingThoughts)
            _ThoughtCard(repo.discoverProfile(id).person.name, text),
        ],
      ),
      footer: AppButton(
        'Add a passing thought',
        onPressed: () => context.push('/discover/ds-25'),
      ),
    );
  }
}

class _ThoughtCard extends StatelessWidget {
  const _ThoughtCard(this.name, this.thought, {this.image});
  final String name;
  final String thought;
  final Widget? image;
  @override
  Widget build(BuildContext context) => DesignPanel(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: 10,
          children: [
            DiscoverInitial(name[0], size: 36, fontSize: 14),
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
        Text(thought, style: const TextStyle(fontSize: 16, letterSpacing: 0)),
        if (image != null)
          ClipRRect(borderRadius: BorderRadius.circular(12), child: image!),
      ],
    ),
  );
}
