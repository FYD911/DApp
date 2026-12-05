import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../chats/chat_session.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk09HiddenScreen extends ConsumerWidget {
  const Lk09HiddenScreen({super.key});

  Future<void> _editWords(BuildContext context, WidgetRef ref) async {
    final value = await editDesignText(
      context,
      title: 'Edit hidden words',
      initialValue: ref.read(hiddenWordsProvider).join(', '),
    );
    if (!context.mounted || value == null) return;
    final words = value
        .split(',')
        .map((word) => word.trim().toLowerCase())
        .where((word) => word.isNotEmpty)
        .toSet()
        .toList();
    ref.read(hiddenWordsProvider.notifier).state = List.unmodifiable(words);
    final repo = ref.read(mockRepositoryProvider);
    final blocked = words.any(repo.likeNote.toLowerCase().contains);
    ref.read(hiddenLikesProvider.notifier).update((items) {
      final result = {...items};
      const reason = 'Hidden: contains a word you blocked';
      if (blocked) {
        result.putIfAbsent('person-0', () => reason);
      } else if (result['person-0'] == reason) {
        result.remove('person-0');
      }
      return Map.unmodifiable(result);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final hidden = ref.watch(hiddenLikesProvider);
    final screenContext = context;
    return DiscoverPage(
      title: 'Hidden likes',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Hidden likes'),
          const DesignCopy(
            'These likes contained your hidden words or harmful comments.',
          ),
          Column(
            spacing: 8,
            children: [
              for (final entry in hidden.entries)
                DesignRow(
                  title: repo.discoverProfile(entry.key).nameAndAge,
                  subtitle: entry.value,
                  leading: DiscoverInitial(
                    repo.discoverProfile(entry.key).person.name[0],
                  ),
                ),
              if (hidden.isNotEmpty) ...[
                DesignRow(
                  title: 'View anyway',
                  subtitle: '',
                  onTap: () async {
                    final id = await showDialog<String>(
                      context: context,
                      builder: (context) => SimpleDialog(
                        title: const Text('View a hidden like'),
                        children: [
                          for (final id in hidden.keys)
                            SimpleDialogOption(
                              onPressed: () => Navigator.pop(context, id),
                              child: Text(repo.discoverProfile(id).nameAndAge),
                            ),
                        ],
                      ),
                    );
                    if (context.mounted && id != null)
                      openLikeDetail(context, id);
                  },
                ),
                DesignRow(
                  title: 'Delete all',
                  subtitle: '',
                  onTap: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete all hidden likes?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                    if (context.mounted && confirmed == true) {
                      final deleted = ref.read(deletedLikesProvider.notifier);
                      deleted.update(
                        (ids) => Set.unmodifiable({...ids, ...hidden.keys}),
                      );
                      ref.read(hiddenLikesProvider.notifier).state = const {};
                    }
                  },
                ),
              ] else
                const DesignCopy('No hidden likes.'),
              DesignRow(
                title: 'Edit hidden words',
                subtitle: '',
                onTap: () => _editWords(context, ref),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        "It's a match",
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("It's a match"),
            content: const Text('You and Ava liked each other.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  openChatThread(screenContext, 'person-0');
                },
                child: const Text('Chat'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
