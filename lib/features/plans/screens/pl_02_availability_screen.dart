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
      _dayParts = {'Morning', 'Evening'},
      _areas = {'South Melbourne', 'CBD'},
      _types = {'Coffee'};
  void _toggle(Set<String> selection, String value) => setState(() {
    if (!selection.remove(value)) selection.add(value);
  });

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Availability",
    body: ScreenColumn(
      children: [
        const ScreenColumn(
          gap: 14,
          children: [
            DesignHeading('When are you free?'),
            DesignCopy('Only times you both pick will show.'),
          ],
        ),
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
                      height: 60,
                      decoration: BoxDecoration(
                        color: _days.contains(day) ? null : AppColors.maroon,
                        gradient: _days.contains(day)
                            ? AppColors.actionGradient
                            : null,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4,
                        children: [
                          Text(
                            day,
                            style: const TextStyle(
                              fontSize: 12,
                              height: 15 / 12,
                            ),
                          ),
                          Text(
                            date,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              height: 21 / 16,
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
        ScreenColumn(
          gap: 0,
          children: [
            PlanChoices(
              const ['Morning', 'Afternoon', 'Evening'],
              selected: _dayParts,
              fill: AppColors.maroon,
              onSelect: (value) => _toggle(_dayParts, value),
            ),
            const SizedBox(height: 20),
            const DesignCopy(
              'Areas',
              size: 13,
              height: 16 / 13,
              weight: FontWeight.w700,
            ),
            const SizedBox(height: 14),
            PlanChoices(
              const ['South Melbourne', 'Fitzroy', 'CBD'],
              selected: _areas,
              fill: AppColors.maroon,
              onSelect: (value) => _toggle(_areas, value),
            ),
            const SizedBox(height: 20),
            const DesignCopy(
              'Date type',
              size: 13,
              height: 16 / 13,
              weight: FontWeight.w700,
            ),
            const SizedBox(height: 14),
            PlanChoices(
              const ['Coffee', 'Walk', 'Dinner'],
              selected: _types,
              fill: AppColors.maroon,
              onSelect: (value) => _toggle(_types, value),
            ),
          ],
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
