import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/models/discover_models.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds09PriorityScreen extends ConsumerStatefulWidget {
  const Ds09PriorityScreen({this.profileId, super.key});
  final String? profileId;
  @override
  ConsumerState<Ds09PriorityScreen> createState() => _Ds09PriorityScreenState();
}

class _Ds09PriorityScreenState extends ConsumerState<Ds09PriorityScreen> {
  late final _note = TextEditingController(
    text: ref.read(mockRepositoryProvider).roseNote,
  );

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _confirm(DiscoverProfile profile) async {
    final send = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Priority interest confirm'),
        content: Text('Send your free Rose to ${profile.person.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Send a Rose'),
          ),
        ],
      ),
    );
    if (!mounted || send != true) return;
    final sent = ref
        .read(discoverProvider.notifier)
        .sendRose(profile.person.id, _note.text.trim());
    if (sent)
      showDiscoverMessage(context, 'Rose sent to ${profile.person.name}');
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final profile = repo.discoverProfile(
      widget.profileId,
      fallback: repo.mutualPickIds.first,
    );
    final available = ref.watch(discoverProvider).roseRecipient == null;
    return DiscoverPage(
      title: 'Priority interest',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          ProfilePhoto(
            profile: profile,
            height: 300,
            overlay: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DesignHeading(profile.nameAndAge, size: 26),
                    DesignCopy(profile.suburb ?? profile.person.city, size: 13),
                  ],
                ),
              ),
            ),
          ),
          const DesignHeading('Send a Rose'),
          ScreenColumn(
            gap: 11,
            children: [
              DesignCopy(
                available
                    ? 'Roses are shown first. You have 1 free Rose this week.'
                    : 'You’ve used your free Rose this week.',
              ),
              DesignField(
                label: 'Add a note',
                hint: '',
                controller: _note,
                lines: 4,
                textStyle: const TextStyle(fontSize: 16, height: 21 / 16),
                contentPadding: const EdgeInsets.fromLTRB(13, 16, 16, 12),
                fixedHeight: 110,
              ),
            ],
          ),
        ],
      ),
      footer: available
          ? AppButton(
              'Priority interest confirm',
              onPressed: () => _confirm(profile),
            )
          : null,
    );
  }
}
