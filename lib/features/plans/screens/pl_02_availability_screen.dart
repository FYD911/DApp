import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl02AvailabilityScreen extends StatefulWidget {
  const Pl02AvailabilityScreen({super.key});
  @override
  State<Pl02AvailabilityScreen> createState() => _Pl02AvailabilityScreenState();
}

class _Pl02AvailabilityScreenState extends State<Pl02AvailabilityScreen> {
  final _days = {'Sat', 'Sun'},
      _dayParts = {'Morning'},
      _areas = {'South Melbourne'},
      _types = {'Coffee', 'Walk'};
  void _toggle(Set<String> selection, String value) => setState(() {
    if (!selection.remove(value)) selection.add(value);
  });

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Availability",
    body: ScreenColumn(
      children: [
        const DesignHeading('When are you free?'),
        const DesignCopy('Only times you both pick will show.'),
        Row(
          spacing: 8,
          children: [
            for (final (day, date) in const [
              ('Thu', '5'),
              ('Fri', '6'),
              ('Sat', '7'),
              ('Sun', '8'),
            ])
              Expanded(
                child: Semantics(
                  selected: _days.contains(day),
                  button: true,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _toggle(_days, day),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _days.contains(day) ? null : AppColors.surface,
                        gradient: _days.contains(day)
                            ? AppColors.actionGradient
                            : null,
                        border: Border.all(
                          color: _days.contains(day)
                              ? AppColors.hot
                              : AppColors.outline,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        spacing: 4,
                        children: [
                          DesignCopy(day, size: 13),
                          Text(
                            date,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 19,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        PlanChoices(
          const ['Morning', 'Afternoon', 'Evening'],
          selected: _dayParts,
          onSelect: (value) => _toggle(_dayParts, value),
        ),
        const DesignCopy('Areas', weight: FontWeight.w700),
        PlanChoices(
          const ['South Melbourne', 'Fitzroy', 'CBD'],
          selected: _areas,
          onSelect: (value) => _toggle(_areas, value),
        ),
        const DesignCopy('Date type', weight: FontWeight.w700),
        PlanChoices(
          const ['Coffee', 'Walk', 'Dinner'],
          selected: _types,
          onSelect: (value) => _toggle(_types, value),
        ),
      ],
    ),
    footer: AppButton(
      'Proposal',
      onPressed: () {
        if (_days.isEmpty || _dayParts.isEmpty) {
          showChatNotice(
            context,
            'Choose availability',
            'Pick a day and time first.',
          );
          return;
        }
        context.push('/plans/pl-03');
      },
    ),
  );
}
