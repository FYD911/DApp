import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';
import '../profile_session.dart';

class Pr12PhotoPromptsScreen extends ConsumerStatefulWidget {
  const Pr12PhotoPromptsScreen({super.key});
  @override
  ConsumerState<Pr12PhotoPromptsScreen> createState() =>
      _Pr12PhotoPromptsScreenState();
}

class _Pr12PhotoPromptsScreenState
    extends ConsumerState<Pr12PhotoPromptsScreen> {
  final _caption = TextEditingController();
  bool _enhanced = false;
  bool _loaded = false;
  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final id =
        GoRouterState.of(context).uri.queryParameters['photo'] ?? 'person-2';
    final key = 'caption:$id';
    final repo = ref.watch(mockRepositoryProvider);
    if (!_loaded) {
      _caption.text = ref.read(profileTextProvider)[key] ?? '';
      _loaded = true;
    }
    return ProfilePage(
      title: 'Photo prompts',
      body: ScreenColumn(
        children: [
          ProfilePhoto(
            profile: repo.discoverProfile(id),
            height: 360,
            portraitOpacity: _enhanced ? .55 : .38,
          ),
          DesignField(
            label: 'Caption',
            hint: 'Top of Mt Dandenong, 6 am',
            controller: _caption,
          ),
          ProfilePicker(
            const ['Enhanced', 'Original'],
            selected: _enhanced ? 'Enhanced' : 'Original',
            onSelect: (value) =>
                setState(() => _enhanced = value == 'Enhanced'),
          ),
        ],
      ),
      footer: AppButton(
        'Identity editor',
        onPressed: () {
          ref
              .read(profileTextProvider.notifier)
              .update((values) => {...values, key: _caption.text.trim()});
          context.push('/profile/pr-13');
        },
      ),
    );
  }
}
