import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/design_widgets.dart';
import '../chats/chat_widgets.dart';
import '../discover/discover_widgets.dart';

class SafetyFlowPage extends DiscoverPage {
  SafetyFlowPage({
    required super.title,
    required List<Widget> children,
    required String action,
    required VoidCallback onAction,
    bool band = false,
    super.key,
  }) : super(
         body: ScreenColumn(children: children),
         footer: AppButton(action, onPressed: onAction),
         footerBand: band,
         footerBandColor: AppColors.surface,
         footerBandPadding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
       );
}

class FlowForm extends StatefulWidget {
  const FlowForm(this.builder, {super.key});

  final Widget Function(BuildContext, FlowFormState) builder;

  @override
  State<FlowForm> createState() => FlowFormState();
}

class FlowFormState extends State<FlowForm> {
  final _text = <String, String>{};
  final _choices = <String, String>{};
  final _switches = <String, bool>{};

  String value(String label) => _text[label] ?? '';

  void setValue(String label, String value) =>
      setState(() => _text[label] = value);

  Future<void> edit(String label, String initial) async {
    final changed = await editDesignText(
      context,
      title: label,
      initialValue: _text[label] ?? initial,
    );
    if (mounted && changed != null) setState(() => _text[label] = changed);
  }

  DesignRow editableRow(String label, String initial, {Widget? trailing}) =>
      DesignRow(
        title: label,
        subtitle: _text[label] ?? initial,
        trailing: trailing,
        onTap: () => edit(label, initial),
      );

  Widget field(
    String label, {
    String hint = '',
    String initial = '',
    bool multiline = false,
    TextInputType? keyboard,
    ValueChanged<String>? onSubmitted,
  }) => ScreenColumn(
    gap: 6,
    children: [
      Text(
        label,
        style: const TextStyle(
          color: AppColors.muted,
          fontSize: 13,
          height: 16 / 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(
        height: multiline ? 110 : 52,
        child: TextFormField(
          initialValue: initial,
          expands: true,
          minLines: null,
          maxLines: null,
          inputFormatters: multiline
              ? null
              : [FilteringTextInputFormatter.singleLineFormatter],
          textInputAction: multiline
              ? TextInputAction.newline
              : TextInputAction.done,
          keyboardType: keyboard,
          textAlignVertical: multiline
              ? TextAlignVertical.top
              : TextAlignVertical.center,
          style: TextStyle(
            fontSize: 16,
            height: 21 / 16,
            fontWeight: multiline ? FontWeight.w500 : FontWeight.w600,
            color: AppColors.text,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 16,
              height: 21 / 16,
              fontWeight: FontWeight.w600,
              color: Color(0xffc69ab6),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.outline),
            ),
            isDense: true,
            contentPadding: multiline
                ? const EdgeInsets.fromLTRB(16, 17, 16, 12)
                : const EdgeInsets.symmetric(horizontal: 16),
          ),
          onChanged: (value) => _text[label] = value,
          onFieldSubmitted: onSubmitted,
        ),
      ),
    ],
  );

  Widget choices(String group, List<String> options, {int selected = 0}) =>
      flowRows([
        for (final option in options)
          DesignRadioCard(
            option,
            selected: (_choices[group] ?? options[selected]) == option,
            onTap: () => setState(() => _choices[group] = option),
          ),
      ]);

  Widget pills(
    String group,
    List<String> options, {
    bool multiple = false,
    bool accentSelection = true,
  }) {
    final current = _choices[group] ?? options.first;
    final selected = current.split('\n').toSet();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final option in options)
          DesignPill(
            option,
            fill: accentSelection ? AppColors.maroon : AppColors.surface,
            accentSelection: accentSelection,
            selected: selected.contains(option),
            onPressed: () => setState(() {
              if (multiple) {
                if (!selected.remove(option)) selected.add(option);
                _choices[group] = selected.join('\n');
              } else {
                _choices[group] = option;
              }
            }),
          ),
      ],
    );
  }

  Widget toggle(
    String label, {
    String subtitle = '',
    bool enabled = false,
    bool solidTrack = false,
  }) {
    final value = _switches[label] ?? enabled;
    return Semantics(
      toggled: value,
      child: DesignRow(
        title: label,
        subtitle: subtitle,
        outlineColor: value && !solidTrack
            ? const Color(0x99ff168b)
            : AppColors.outline,
        trailing: DesignSwitch(
          enabled: value,
          darkOnKnob: solidTrack,
          onTrackColor: solidTrack ? AppColors.hot : null,
        ),
        onTap: () => setState(() => _switches[label] = !value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, this);
}

ScreenColumn flowRows(List<Widget> children) =>
    ScreenColumn(gap: 8, children: children);

DesignRow flowLink(
  BuildContext context,
  String title,
  String route, {
  String subtitle = '',
}) => DesignRow(
  title: title,
  subtitle: subtitle,
  onTap: () => context.push(route),
);

DesignRow flowNotice(
  BuildContext context,
  String title,
  String message, {
  String subtitle = '',
}) => DesignRow(
  title: title,
  subtitle: subtitle,
  onTap: () => showChatNotice(context, title, message),
);

class FlowTimeline extends StatelessWidget {
  const FlowTimeline(this.steps, {super.key});

  final List<(String, String)> steps;

  @override
  Widget build(BuildContext context) => ScreenColumn(
    gap: 0,
    children: [
      for (final (index, (title, detail)) in steps.indexed)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: switch (index) {
                      0 => AppColors.hot,
                      1 => AppColors.surface,
                      _ => AppColors.outline,
                    },
                    border: index == 1
                        ? Border.all(color: AppColors.hot)
                        : null,
                  ),
                  child: index == 0
                      ? const Icon(Icons.check, size: 14)
                      : Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.text,
                          ),
                        ),
                ),
                if (index < steps.length - 1)
                  Container(
                    width: 2,
                    height: detail.isEmpty ? 17 : 25,
                    color: AppColors.outline,
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ScreenColumn(
                  gap: 1,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 19 / 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (detail.isNotEmpty) DesignCopy(detail, size: 13),
                  ],
                ),
              ),
            ),
          ],
        ),
    ],
  );
}

class FlowCallout extends StatelessWidget {
  const FlowCallout(
    this.message, {
    this.icon = 'rules-safe',
    this.bold = false,
    super.key,
  });

  final String message;
  final String icon;
  final bool bold;

  @override
  Widget build(BuildContext context) => DesignPanel(
    strong: true,
    child: Row(
      crossAxisAlignment: bold
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      spacing: 10,
      children: [
        DesignIcon(icon, 18),
        Expanded(
          child: Text(
            message,
            style: TextStyle(
              fontSize: bold ? 16 : 14,
              height: bold ? 21 / 16 : 1.45,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              color: bold ? AppColors.text : designPink,
            ),
          ),
        ),
      ],
    ),
  );
}

class FlowStatusHero extends DesignStatusHero {
  const FlowStatusHero({
    required super.icon,
    required super.title,
    required super.detail,
    super.detailSize,
    super.key,
  }) : super(
         badgeTopMargin: 0,
         badgeGradient: const LinearGradient(
           begin: Alignment(-.58, -1),
           end: Alignment(.58, 1),
           colors: [AppColors.rich, AppColors.wine],
         ),
       );
}
