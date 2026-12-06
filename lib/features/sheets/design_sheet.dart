import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';
import 'sheet_navigation.dart';
import 'sheet_spec.dart';

class DesignSheet extends StatefulWidget {
  const DesignSheet({
    required this.spec,
    this.launch,
    this.background,
    super.key,
  });
  final SheetSpec spec;
  final SheetLaunch? launch;
  final Widget? background;

  @override
  State<DesignSheet> createState() => _DesignSheetState();
}

class _DesignSheetState extends State<DesignSheet> {
  late final _draft = TextEditingController(
    text: widget.launch?.note ?? _initialNote,
  );
  final _selected = <int, int>{};
  bool _checked = true;

  String get _initialNote =>
      widget.spec.sections
          .where((section) => section.kind == SheetSectionKind.note)
          .firstOrNull
          ?.entries
          .first
          .$2 ??
      '';

  void _finish(int index) {
    if (widget.background != null) {
      context.go(widget.spec.background);
      return;
    }
    String? choice;
    for (final (i, section) in widget.spec.sections.indexed) {
      final selected = _selection(i, section);
      if (selected >= 0 && selected < section.entries.length) {
        choice = section.entries[selected].$1;
        break;
      }
      if (section.kind == SheetSectionKind.stars) choice = '${selected + 1}';
    }
    context.pop(
      SheetResult(
        action: index,
        choice: choice,
        note: _draft.text,
        checked: _checked,
      ),
    );
  }

  int _selection(int index, SheetSection section) =>
      _selected[index] ??
      (widget.launch?.choice == null
          ? section.selected
          : section.entries.indexWhere(
              (entry) => entry.$1 == widget.launch!.choice,
            ));

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final detail = widget.launch?.detail ?? spec.detail;
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (widget.background case final Widget background) ...[
            ColoredBox(
              color: AppColors.dark,
              child: ExcludeSemantics(
                child: IgnorePointer(
                  child: Transform.translate(
                    offset: const Offset(0, -12),
                    child: Opacity(
                      opacity: spec.scrimAlpha == 158 ? .8 : 1,
                      child: background,
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => _finish(-1),
              child: ColoredBox(
                color: AppColors.dark.withAlpha(spec.scrimAlpha),
              ),
            ),
          ],
          Align(
            alignment: spec.banner
                ? Alignment.topCenter
                : Alignment.bottomCenter,
            child: Padding(
              padding: spec.banner
                  ? const EdgeInsets.fromLTRB(12, 56, 12, 0)
                  : EdgeInsets.zero,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Material(
                  color: AppColors.wine,
                  borderRadius: spec.banner
                      ? BorderRadius.circular(22)
                      : const BorderRadius.vertical(top: Radius.circular(28)),
                  clipBehavior: Clip.antiAlias,
                  child: CustomPaint(
                    foregroundPainter: _SheetLip(spec.banner ? 22 : 28),
                    child: SafeArea(
                      top: false,
                      minimum: EdgeInsets.only(
                        bottom: MediaQuery.viewInsetsOf(context).bottom,
                      ),
                      child: SingleChildScrollView(
                        padding: spec.banner
                            ? const EdgeInsets.fromLTRB(16, 15, 16, 24)
                            : const EdgeInsets.fromLTRB(20, 13, 20, 24),
                        child: ScreenColumn(
                          gap: spec.banner ? 12 : 14,
                          children: [
                            if (!spec.banner)
                              Center(
                                child: Container(
                                  width: 44,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: AppColors.outline,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),
                            Row(
                              spacing: 14,
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.maroon,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: DesignIcon(spec.icon, 26),
                                ),
                                Expanded(
                                  child: ScreenColumn(
                                    gap: 4,
                                    children: [
                                      Text(
                                        widget.launch?.title ?? spec.title,
                                        style: const TextStyle(
                                          fontSize: 21,
                                          height: 1.15,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0,
                                        ),
                                      ),
                                      if (detail.isNotEmpty)
                                        DesignCopy(
                                          detail,
                                          size: 14,
                                          height: 1.55,
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            for (final (index, section)
                                in spec.sections.indexed)
                              _body(index, section),
                            if (spec.banner && spec.actions.length > 1)
                              Row(
                                spacing: 8,
                                children: [
                                  for (final (index, action)
                                      in spec.actions.indexed)
                                    Expanded(child: _action(index, action)),
                                ],
                              )
                            else
                              ScreenColumn(
                                gap: 8,
                                children: [
                                  for (final (index, action)
                                      in spec.actions.indexed)
                                    _action(index, action),
                                ],
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _action(int index, String action) => AppButton(
    action,
    primary: index == 0,
    outlined: index == 1 && widget.spec.outlinedSecond,
    minHeight: index == 0 ? 50 : 52,
    onPressed: () => _finish(index),
  );

  Widget _body(int index, SheetSection section) {
    final selected = _selection(index, section);
    void select(int choice) => setState(() => _selected[index] = choice);
    final entries = section.entries;
    switch (section.kind) {
      case SheetSectionKind.choices:
        return ScreenColumn(
          gap: 8,
          children: [
            for (final (i, (label, detail)) in entries.indexed)
              DesignRadioCard(
                label,
                detail: detail.isEmpty ? null : detail,
                selected: i == selected,
                onTap: () => select(i),
              ),
          ],
        );
      case SheetSectionKind.rows:
        return ScreenColumn(
          gap: 8,
          children: [
            for (final (i, (label, detail)) in entries.indexed)
              DesignRow(
                icon: section.rowIcons.isEmpty ? null : section.rowIcons[i],
                title: label,
                subtitle: label == 'Pay with'
                    ? widget.launch?.person ?? detail
                    : detail,
              ),
          ],
        );
      case SheetSectionKind.chips:
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, (label, _)) in entries.indexed)
              DesignPill(
                label,
                selected: i == selected,
                accentSelection: section.accent,
                fill: section.alternate ? AppColors.maroon : AppColors.surface,
                onPressed: () => select(i),
              ),
          ],
        );
      case SheetSectionKind.note:
        return DesignField(
          label: entries.first.$1,
          hint: '',
          controller: _draft,
          lines: 3,
          fixedHeight: 110,
          fillColor: section.alternate
              ? const Color(0xff3b3b3b)
              : AppColors.surface,
          textStyle: const TextStyle(fontSize: 16, height: 21 / 16),
          contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        );
      case SheetSectionKind.footnote:
        return DesignCopy(
          entries.first.$1,
          size: 13,
          align: section.alternate ? TextAlign.center : null,
        );
      case SheetSectionKind.stats:
        return Row(
          spacing: 8,
          children: [
            for (final (value, label) in entries)
              Expanded(
                child: DesignPanel(
                  bordered: false,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 14,
                  ),
                  child: ScreenColumn(
                    gap: 0,
                    children: [
                      Text(
                        value,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          height: 30 / 24,
                          color: AppColors.hot,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      DesignCopy(
                        label,
                        size: 12,
                        height: 15 / 12,
                        align: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      case SheetSectionKind.person:
        final name = widget.launch?.person ?? entries.first.$1;
        return DesignRow(
          title: name,
          subtitle: entries.first.$2,
          leading: DiscoverInitial(name[0]),
        );
      case SheetSectionKind.toggle:
        return Semantics(
          toggled: _checked,
          child: DesignRow(
            title: entries.first.$1,
            subtitle: entries.first.$2,
            trailing: DesignSwitch(
              enabled: _checked,
              darkOnKnob: true,
              onTrackColor: AppColors.hot,
            ),
            onTap: () => setState(() => _checked = !_checked),
          ),
        );
      case SheetSectionKind.avatar:
        return Center(
          child: DiscoverInitial(
            entries.first.$1,
            size: 96,
            fontSize: 38,
            gradient: const LinearGradient(
              begin: Alignment(-.36, -1),
              end: Alignment(.36, 1),
              colors: [AppColors.hot, AppColors.rich],
            ),
          ),
        );
      case SheetSectionKind.quote:
        return DesignPanel(
          strong: section.alternate,
          child: ScreenColumn(
            gap: 10,
            children: [
              for (final (i, (copy, _)) in entries.indexed)
                if (i == 0 && entries.length > 1)
                  if (section.alternate)
                    Text(
                      copy,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 21 / 16,
                        color: designPink,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  else
                    DesignCopy(copy, size: 13)
                else
                  Text(
                    widget.spec.title == 'AI draft'
                        ? widget.launch?.note ?? copy
                        : copy,
                    style: const TextStyle(fontSize: 15, height: 1.55),
                  ),
            ],
          ),
        );
      case SheetSectionKind.notice:
        return DesignPanel(
          strong: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              DesignIcon(section.alternate ? 'plan-check' : 'rules-safe', 18),
              Expanded(
                child: Text(
                  entries.first.$1,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: designPink,
                  ),
                ),
              ),
            ],
          ),
        );
      case SheetSectionKind.photo:
        return ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Container(
            height: 160,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-.45, -1),
                end: Alignment(.45, 1),
                colors: [AppColors.maroon, AppColors.rich, AppColors.purple],
                stops: [0, .52, 1],
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) => OverflowBox(
                maxHeight: double.infinity,
                alignment: Alignment.bottomCenter,
                child: Opacity(
                  opacity: .55,
                  child: SvgPicture.asset(
                    'assets/icons/photo-avatar.svg',
                    width: constraints.maxWidth * .7,
                  ),
                ),
              ),
            ),
          ),
        );
      case SheetSectionKind.preview:
        return Center(
          child: Container(
            width: section.alternate ? 84 : double.infinity,
            height: section.alternate ? 84 : 180,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.dark,
              gradient: section.alternate ? AppColors.actionGradient : null,
              borderRadius: BorderRadius.circular(section.alternate ? 42 : 18),
            ),
            child: DesignIcon(entries.first.$1, section.alternate ? 36 : 40),
          ),
        );
      case SheetSectionKind.stars:
        return Wrap(
          spacing: 8,
          children: [
            for (var i = 0; i < 5; i++)
              InkWell(
                onTap: () => select(i),
                child: Semantics(
                  button: true,
                  selected: i <= selected,
                  label: '${i + 1} stars',
                  child: SvgPicture.asset(
                    'assets/icons/sheet-03.svg',
                    width: 34,
                    height: 34,
                    colorFilter: ColorFilter.mode(
                      i <= selected ? AppColors.hot : AppColors.outline,
                      BlendMode.srcIn,
                    ),
                    excludeFromSemantics: true,
                  ),
                ),
              ),
          ],
        );
    }
  }
}

class _SheetLip extends CustomPainter {
  const _SheetLip(this.corner);
  final double corner;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = Radius.circular(corner);
    final lip = Path()
      ..moveTo(.5, corner + .5)
      ..arcToPoint(Offset(corner + .5, .5), radius: radius)
      ..lineTo(size.width - corner - .5, .5)
      ..arcToPoint(Offset(size.width - .5, corner + .5), radius: radius);
    canvas.drawPath(
      lip,
      Paint()
        ..color = const Color(0x88ff168b)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant _SheetLip oldDelegate) =>
      oldDelegate.corner != corner;
}
