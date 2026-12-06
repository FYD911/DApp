import 'package:go_router/go_router.dart';
import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

class Pl22DateSpotsScreen extends StatefulWidget {
  const Pl22DateSpotsScreen({super.key});
  @override
  State<Pl22DateSpotsScreen> createState() => _Pl22DateSpotsScreenState();
}

class _Pl22DateSpotsScreenState extends State<Pl22DateSpotsScreen> {
  String _kind = 'Coffee';
  String? _venue;
  static const _places = {
    'Coffee': [
      ('Higher Ground', 'CBD · 2 km from each of you'),
      ('Market Lane Coffee', 'Prahran · 3 km'),
      ('Albert Park Lake', 'Walk · 4 km'),
    ],
    'Walk': [('Albert Park Lake', 'Walk · 4 km')],
    'Dinner': [('Higher Ground', 'CBD · 2 km from each of you')],
    'Activity': [('Albert Park Lake', 'Walk · 4 km')],
  };

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Date spot ideas",
    body: ScreenColumn(
      children: [
        const DesignHeading('Date spots near you both'),
        PlanChoices(
          _places.keys.toList(),
          selected: {_kind},
          onSelect: (kind) => setState(() {
            _kind = kind;
            _venue = null;
          }),
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (place, detail) in _places[_kind]!)
              DesignRow(
                title: place,
                subtitle: detail,
                icon: 'plan-pin',
                onTap: () => setState(() => _venue = place),
                trailing: _venue == place
                    ? const Icon(Icons.check, color: AppColors.hot, size: 18)
                    : null,
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Venue info card',
      onPressed: () async {
        final selected = _places[_kind]!.firstWhere(
          (place) => place.$1 == _venue,
          orElse: () => _places[_kind]!.first,
        );
        final result = await openDesignSheet(
          context,
          16,
          title: selected.$1 == 'Higher Ground' ? null : selected.$1,
          detail: selected.$1 == 'Higher Ground' ? null : selected.$2,
        );
        if (mounted && result?.confirmed == true) context.push('/plans/pl-11');
      },
    ),
  );
}
