import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm14TopicScreen extends StatefulWidget {
  const Cm14TopicScreen({super.key});
  @override
  State<Cm14TopicScreen> createState() => _Cm14TopicScreenState();
}

class _Cm14TopicScreenState extends State<Cm14TopicScreen> {
  bool _joined = false;

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Topic page",
    body: ScreenColumn(
      children: [
        const DesignHeading('#hiking'),
        const DesignCopy('12k posts · 3.1k members'),
        const DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 8,
            children: [
              Text(
                'Question of the week',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: designPink,
                ),
              ),
              Text('Your favourite day hike near Melbourne?'),
            ],
          ),
        ),
        const DesignCopy('Top members'),
        const Wrap(
          spacing: 12,
          children: [
            CommunityInitial('Liam', size: 48, fontSize: 19),
            CommunityInitial('Noah', size: 48, fontSize: 19),
            CommunityInitial('Omar', size: 48, fontSize: 19),
            CommunityInitial('Ethan', size: 48, fontSize: 19),
          ],
        ),
      ],
    ),
    footer: AppButton(
      _joined ? 'Joined topic' : 'Join topic and add to my interests',
      onPressed: () => setState(() => _joined = !_joined),
    ),
  );
}
