import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pr30PhotoInsightsScreen extends ConsumerStatefulWidget {
  const Pr30PhotoInsightsScreen({super.key});
  @override
  ConsumerState<Pr30PhotoInsightsScreen> createState() =>
      _Pr30PhotoInsightsScreenState();
}

class _Pr30PhotoInsightsScreenState
    extends ConsumerState<Pr30PhotoInsightsScreen> {
  String _zone = 'Dating';
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return ProfilePage(
      title: 'Photo insights',
      body: ScreenColumn(
        children: [
          const DesignHeading('Photo insights'),
          ProfilePicker(
            const ['Dating', 'Marriage'],
            selected: _zone,
            onSelect: (value) => setState(() => _zone = value),
          ),
          Row(
            spacing: 10,
            children: [
              for (final id in [
                _zone == 'Dating' ? 'person-3' : 'person-1',
                _zone == 'Dating' ? 'person-1' : 'person-3',
                'person-5',
              ])
                Expanded(
                  child: ProfilePhoto(
                    profile: repo.discoverProfile(id),
                    height: 130,
                    radius: 20,
                    portraitOpacity: .55,
                  ),
                ),
            ],
          ),
          const ScreenColumn(
            gap: 8,
            children: [
              DesignProgress(
                'Photo 2 (hike)',
                'Most liked',
                .64,
                labelHeight: 1.2,
              ),
              DesignProgress('Photo 1', '', .22, labelHeight: 1.2),
              DesignProgress('Photo 3', '', .14, labelHeight: 1.2),
            ],
          ),
          const DesignNotice('discover-today', 'Try your hiking photo first.'),
        ],
      ),
      footer: AppButton(
        'Voice intro and AI rebuild',
        onPressed: () => context.push('/profile/pr-03'),
      ),
    );
  }
}
