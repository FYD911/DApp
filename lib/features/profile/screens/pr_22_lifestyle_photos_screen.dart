import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';
import '../profile_session.dart';

class Pr22LifestylePhotosScreen extends ConsumerStatefulWidget {
  const Pr22LifestylePhotosScreen({super.key});
  @override
  ConsumerState<Pr22LifestylePhotosScreen> createState() =>
      _Pr22LifestylePhotosScreenState();
}

class _Pr22LifestylePhotosScreenState
    extends ConsumerState<Pr22LifestylePhotosScreen> {
  int _current = 0;
  final _stories = <int>{0};
  Future<void> _story() async {
    if (await confirmChatAction(
          context,
          'Voice story recorder',
          'Attach a 15-second sample story to photo ${_current + 1}?',
          'Use sample',
        ) &&
        mounted) {
      setState(() => _stories.add(_current));
      if (!ref.read(profileStoryQuestProvider)) {
        ref.read(profileStoryQuestProvider.notifier).state = true;
        ref
            .read(profileCreditsProvider.notifier)
            .update((credits) => credits + 20);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return ProfilePage(
      title: 'Lifestyle photos and voice stories',
      titleFontSize: 16,
      titleMaxWidth: 225,
      body: ScreenColumn(
        children: [
          const DesignHeading('Lifestyle photos'),
          Row(
            spacing: 8,
            children: [
              for (final (index, id) in const [
                'person-4',
                'person-6',
                'ethan',
              ].indexed)
                Expanded(
                  child: Semantics(
                    selected: index == _current,
                    button: true,
                    label: 'Photo ${index + 1}',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () => setState(() => _current = index),
                      child: ProfilePhoto(
                        profile: repo.discoverProfile(id),
                        height: 140,
                        radius: 16,
                        portraitOpacity: .55,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          ScreenColumn(
            gap: 8,
            children: [
              if (_stories.contains(_current))
                DesignRow(
                  title: 'Voice story on photo ${_current + 1}',
                  subtitle: '0:15',
                  onTap: () => showChatNotice(
                    context,
                    'Voice story',
                    'Sample voice story · 0:15',
                  ),
                ),
              DesignRow(
                title: 'Add a voice story',
                subtitle: 'Up to 20 seconds',
                onTap: _story,
              ),
            ],
          ),
        ],
      ),
      footer: AppButton('Voice story recorder', onPressed: _story),
    );
  }
}
