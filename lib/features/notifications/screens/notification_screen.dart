import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/design_widgets.dart';
import '../../communities/community_widgets.dart';
import '../../safety/safety_flow_widgets.dart';

Widget notificationCentre(BuildContext context) => SafetyFlowPage(
  title: 'Notifications',
  action: 'Team inbox',
  onAction: () => context.push('/chats/ch-16'),
  children: [
    flowRows([
      for (final (name, age, message, time, route) in const [
        ('Ava', 27, 'liked your photo', '2m', '/likes/lk-01'),
        ('Liam', 31, 'is your Mutual Pick today', '1h', '/discover/ds-02'),
        ('Mia', 28, 'sent a message', '3h', '/chats/ch-02'),
        ('Omar', 32, 'confirmed Saturday coffee', 'Tue', '/plans/pl-04'),
      ])
        DesignRow(
          title: '$name, $age',
          subtitle: message,
          leading: CommunityInitial(name),
          trailing: DesignCopy(time, size: 13, height: 16 / 13),
          onTap: () => context.push(route),
        ),
    ]),
  ],
);
