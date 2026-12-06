import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';

class ChatPage extends DiscoverPage {
  const ChatPage({
    required super.title,
    required super.body,
    required Widget super.footer,
    super.footerLift = 2,
    super.key,
  }) : super(footerBand: true);
}

const chatPalette = <String, Color>{
  'Rose': AppColors.pink,
  'Orchid': AppColors.purple,
  'Berry': AppColors.rich,
  'Plum': AppColors.deepPurple,
  'Mulberry': AppColors.maroon,
  'Midnight': AppColors.dark,
  'Hot pink': AppColors.hot,
  'Wine': AppColors.wine,
};

class ChatInitial extends StatelessWidget {
  const ChatInitial(
    this.name, {
    this.size = 44,
    this.fontSize = 17,
    this.colors,
    super.key,
  });

  final String name;
  final double size;
  final double fontSize;
  final List<Color>? colors;

  @override
  Widget build(BuildContext context) => DiscoverInitial(
    name[0],
    size: size,
    fontSize: fontSize,
    gradient: LinearGradient(
      begin: const Alignment(-.34, -1),
      end: const Alignment(.34, 1),
      colors:
          colors ??
          switch (name) {
            'Ava' ||
            'Zara' ||
            'Liam' ||
            'Ethan' => const [AppColors.hot, AppColors.rich],
            'Omar' || 'Sofia' => const [AppColors.purple, AppColors.maroon],
            'Noah' || 'Mia' => const [AppColors.rich, AppColors.maroon],
            _ => const [AppColors.deepPurple, AppColors.wine],
          },
    ),
  );
}

class ChatToggle extends StatelessWidget {
  const ChatToggle(
    this.label, {
    required this.value,
    required this.onChanged,
    this.subtitle = '',
    this.greyOff = false,
    this.darkOnKnob = false,
    this.verticalPadding = 10,
    this.minHeight = 56,
    super.key,
  });

  final String label;
  final String subtitle;
  final bool value;
  final bool greyOff;
  final bool darkOnKnob;
  final double verticalPadding;
  final double minHeight;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    toggled: value,
    child: DesignRow(
      title: label,
      subtitle: subtitle,
      trailing: DesignSwitch(
        enabled: value,
        greyOff: greyOff,
        darkOnKnob: darkOnKnob,
      ),
      verticalPadding: verticalPadding,
      minHeight: minHeight,
      onTap: () => onChanged(!value),
    ),
  );
}

Future<void> showChatNotice(
  BuildContext context,
  String title,
  String message,
) => showDialog<void>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Done'),
      ),
    ],
  ),
);

Future<bool> confirmChatAction(
  BuildContext context,
  String title,
  String message,
  String action,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    required this.text,
    this.mine = false,
    this.image,
    this.viewOnce = false,
    this.outgoingColor,
    this.incomingColor = AppColors.surface,
    super.key,
  });
  final String text;
  final bool mine;
  final Uint8List? image;
  final bool viewOnce;
  final Color? outgoingColor;
  final Color incomingColor;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: constraints.maxWidth * .78),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: mine ? outgoingColor : incomingColor,
          gradient: mine && outgoingColor == null
              ? AppColors.actionGradient
              : null,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(mine ? 18 : 6),
            bottomRight: Radius.circular(mine ? 6 : 18),
          ),
        ),
        child: Column(
          spacing: 6,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  image!,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Text('Photo unavailable'),
                ),
              ),
            if (image != null && viewOnce)
              const DesignCopy('View once', size: 13),
            if (text.isNotEmpty)
              Text(
                text,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  color: Colors.white,
                  letterSpacing: 0,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class ChatActionIcon extends StatelessWidget {
  const ChatActionIcon(this.icon, {super.key}) : asset = null;
  const ChatActionIcon.asset(this.asset, {super.key}) : icon = null;
  final IconData? icon;
  final String? asset;

  @override
  Widget build(BuildContext context) => Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      color: AppColors.surfaceStrong,
      borderRadius: BorderRadius.circular(12),
    ),
    child: asset != null
        ? Center(child: DesignIcon(asset!, 20))
        : Icon(icon, color: AppColors.hot, size: 20),
  );
}

class ChatHero extends StatelessWidget {
  const ChatHero({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 14,
    children: [
      Container(
        width: 104,
        height: 104,
        decoration: const BoxDecoration(
          color: AppColors.surfaceStrong,
          shape: BoxShape.circle,
        ),
        child: Center(child: DesignIcon(icon, 43)),
      ),
      Column(
        spacing: 8,
        children: [
          DesignHeading(title, align: TextAlign.center),
          DesignCopy(subtitle, align: TextAlign.center),
        ],
      ),
    ],
  );
}
