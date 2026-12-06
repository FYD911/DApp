import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl13DinnerPreferencesScreen extends StatefulWidget {
  const Pl13DinnerPreferencesScreen({super.key});
  @override
  State<Pl13DinnerPreferencesScreen> createState() =>
      _Pl13DinnerPreferencesScreenState();
}

class _Pl13DinnerPreferencesScreenState
    extends State<Pl13DinnerPreferencesScreen> {
  final _area = TextEditingController();
  String _budget = r'$$';
  final _diet = {'Halal'};
  bool _stepFree = false;

  @override
  void dispose() {
    _area.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Dinner preferences",
    body: ScreenColumn(
      children: [
        const DesignHeading('Dinner preferences'),
        DesignField(label: 'Area', hint: 'Inner north', controller: _area),
        PlanChoices(
          const [r'$', r'$$', r'$$$'],
          selected: {_budget},
          onSelect: (item) => setState(() => _budget = item),
        ),
        const DesignCopy('Diet', weight: FontWeight.w700),
        PlanChoices(
          const ['Halal', 'Vegetarian', 'Vegan', 'No limits'],
          selected: _diet,
          onSelect: (item) => setState(() {
            if (item == 'No limits') {
              _diet
                ..clear()
                ..add(item);
            } else {
              _diet.remove('No limits');
              if (!_diet.remove(item)) _diet.add(item);
            }
          }),
        ),
        ChatToggle(
          'Step-free access',
          greyOff: true,
          value: _stepFree,
          onChanged: (value) => setState(() => _stepFree = value),
        ),
      ],
    ),
    footer: AppButton(
      "Live voice round",
      onPressed: () => context.push('/plans/pl-09'),
    ),
  );
}
