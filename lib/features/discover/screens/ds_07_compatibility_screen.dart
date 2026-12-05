import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds07CompatibilityScreen extends ConsumerWidget {
  const Ds07CompatibilityScreen({this.profileId, super.key});
  final String? profileId;

  Future<void> _like(
    BuildContext context,
    WidgetRef ref,
    DiscoverProfile profile,
  ) async {
    var note = ref.read(discoverProvider).notes[profile.person.id] ?? '';
    final action = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Like with a note'),
        content: TextFormField(
          initialValue: note,
          onChanged: (value) => note = value,
          maxLength: 200,
          maxLines: 3,
          decoration: const InputDecoration(labelText: 'Add a note'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'rose'),
            child: const Text('Send a Rose'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'like'),
            child: const Text('Send like'),
          ),
        ],
      ),
    );
    if (!context.mounted || action == null) return;
    if (action == 'rose') {
      context.push(
        Uri(
          path: '/discover/ds-09',
          queryParameters: {'profile': profile.person.id},
        ).toString(),
      );
    } else {
      ref
          .read(discoverProvider.notifier)
          .likeWithNote(profile.person.id, note.trim());
      showDiscoverMessage(context, 'Liked ${profile.person.name}');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final profile = repo.discoverProfile(profileId);
    final companion = repo.discoverProfile(
      null,
      fallback: profile.person.id == repo.featuredSwipeId
          ? 'person-0'
          : repo.featuredSwipeId,
    );
    return DiscoverPage(
      title: 'Compatibility map',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 8,
            children: [
              for (final person in [profile, companion])
                Expanded(
                  child: ProfilePhoto(profile: person, height: 150, radius: 18),
                ),
            ],
          ),
          DesignHeading('${(profile.match + 5).clamp(0, 100)}% values match'),
          Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (label, score) in repo.compatibilityScores)
                DesignProgress(
                  label,
                  '$score%',
                  score / 100,
                  labelHeight: 1.25,
                ),
            ],
          ),
          const DesignCopy(
            'Scores come from both your answers. Exact answers stay private.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Like with a note',
        onPressed: () => _like(context, ref, profile),
      ),
    );
  }
}
