import '../../../core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../settings_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../profile/profile_widgets.dart';

class St08VisibilityPreviewScreen extends ConsumerStatefulWidget {
  const St08VisibilityPreviewScreen({super.key});
  @override
  ConsumerState<St08VisibilityPreviewScreen> createState() =>
      _St08VisibilityPreviewScreenState();
}

class _St08VisibilityPreviewScreenState
    extends ConsumerState<St08VisibilityPreviewScreen> {
  String _zone = 'Marriage';
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final blurred = _zone == 'Marriage';
    return SettingsPage(
      title: 'Visibility preview',
      body: ScreenColumn(
        children: [
          ProfilePicker(
            const ['Dating', 'Marriage'],
            accentSelection: false,
            selected: _zone,
            onSelect: (value) => setState(() => _zone = value),
          ),
          ProfilePhoto(
            profile: repo.discoverProfile('person-1'),
            height: 340,
            background: const LinearGradient(
              begin: Alignment(-.45, -1),
              end: Alignment(.45, 1),
              colors: [AppColors.maroon, AppColors.rich, AppColors.purple],
              stops: [0, .52, 1],
            ),
            portraitOpacity: .55,
            portraitColor: const Color(0xfff1e9e4),
            overlay: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 0,
                  children: [
                    const Text(
                      'Zara, 29',
                      style: TextStyle(
                        fontSize: 26,
                        height: 33 / 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0,
                      ),
                    ),
                    Text(
                      blurred
                          ? 'Photos blurred · first name only'
                          : 'Profile visible',
                      style: const TextStyle(fontSize: 13, height: 16 / 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
          DesignCopy('This is how people in $_zone see you.', size: 13),
        ],
      ),
      footer: AppButton(
        'AI settings',
        onPressed: () => context.push('/settings/st-05'),
      ),
    );
  }
}
