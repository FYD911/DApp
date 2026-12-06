import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pr24VideoPromptsScreen extends ConsumerStatefulWidget {
  const Pr24VideoPromptsScreen({super.key});
  @override
  ConsumerState<Pr24VideoPromptsScreen> createState() =>
      _Pr24VideoPromptsScreenState();
}

class _Pr24VideoPromptsScreenState
    extends ConsumerState<Pr24VideoPromptsScreen> {
  bool _muted = false;
  String? _trim;
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return ProfilePage(
      title: 'Video prompts',
      body: ScreenColumn(
        children: [
          ProfilePhoto(
            profile: repo.discoverProfile('person-5'),
            height: 420,
            portraitOpacity: .55,
          ),
          Wrap(
            spacing: 8,
            children: [
              DesignPill(
                _trim ?? 'Trim',
                primary: true,
                onPressed: () async {
                  final length = await pickProfileValue(
                    context,
                    'Clip length',
                    const ['10 seconds', '15 seconds', '20 seconds'],
                  );
                  if (mounted && length != null) setState(() => _trim = length);
                },
              ),
              DesignPill(
                _muted ? 'Unmute' : 'Mute',
                selected: _muted,
                onPressed: () => setState(() => _muted = !_muted),
              ),
              DesignPill(
                'Retake',
                onPressed: () => setState(() {
                  _muted = false;
                  _trim = null;
                }),
              ),
            ],
          ),
          const DesignCopy('Video prompts launch later.', size: 13),
        ],
      ),
      footer: AppButton(
        'Photo insights',
        onPressed: () => context.push('/profile/pr-30'),
      ),
    );
  }
}
