import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';

class Lk05FiltersScreen extends ConsumerWidget {
  const Lk05FiltersScreen({super.key});

  Future<void> _pick(
    BuildContext context,
    String title,
    List<String> options,
    ValueChanged<String> onSelect,
  ) async {
    final value = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(title),
        children: [
          for (final option in options)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, option),
              child: Text(option),
            ),
        ],
      ),
    );
    if (context.mounted && value != null) onSelect(value);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(likesFiltersProvider);
    final notifier = ref.read(likesFiltersProvider.notifier);
    return DiscoverPage(
      title: 'Likes filters and sort',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Filter likes'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final sort in LikeSort.values)
                DesignPill(
                  sort.label,
                  selected: filter.sort == sort,
                  onPressed: () =>
                      notifier.update((value) => value.change(sort: sort)),
                ),
            ],
          ),
          Column(
            spacing: 8,
            children: [
              Semantics(
                toggled: filter.verified,
                child: DesignRow(
                  title: 'Verified only',
                  subtitle: '',
                  trailing: DesignSwitch(enabled: filter.verified),
                  onTap: () => notifier.update(
                    (value) => value.change(verified: !value.verified),
                  ),
                ),
              ),
              Semantics(
                toggled: filter.withNote,
                child: DesignRow(
                  title: 'With a note',
                  subtitle: '',
                  trailing: DesignSwitch(enabled: filter.withNote),
                  onTap: () => notifier.update(
                    (value) => value.change(withNote: !value.withNote),
                  ),
                ),
              ),
              DesignRow(
                title: 'Age',
                verticalPadding: 8,
                subtitle: filter.age,
                onTap: () => _pick(
                  context,
                  'Age',
                  ['26 to 34', '18 to 40', '30 to 45'],
                  (age) => notifier.update((value) => value.change(age: age)),
                ),
              ),
              DesignRow(
                title: 'Distance',
                verticalPadding: 8,
                subtitle: filter.distance,
                onTap: () => _pick(
                  context,
                  'Distance',
                  ['Within 25 km', 'Within 50 km', 'Within 100 km'],
                  (distance) => notifier.update(
                    (value) => value.change(distance: distance),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Free likes reveal',
        onPressed: () => context.push('/likes/lk-06'),
      ),
    );
  }
}
