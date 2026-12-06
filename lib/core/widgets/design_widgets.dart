import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'app_widgets.dart';

const designPink = Color(0xffff83c3);

class DesignIcon extends StatelessWidget {
  const DesignIcon(this.name, this.size, {super.key});
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/icons/$name.svg',
    height: size,
    width: size,
    excludeFromSemantics: true,
  );
}

double designBodyTopPadding(double base, {required bool hasHeroIcon}) =>
    hasHeroIcon ? base : base + 4;

class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    required this.body,
    required this.footer,
    this.title,
    this.leading,
    this.footerBottom = 22,
    this.bodySidePadding = 18,
    this.bodyTopPadding = 8,
    this.hasHeroIcon = false,
    this.onBack,
    super.key,
  });

  final Widget body;
  final Widget footer;
  final String? title;
  final Widget? leading;
  final double footerBottom;
  final double bodySidePadding;
  final double bodyTopPadding;
  final bool hasHeroIcon;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: DesignBackdrop(
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DesignTopBar(
                  title: title ?? '',
                  leading: leading,
                  onBack:
                      onBack ??
                      () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/onboarding/on-01');
                        }
                      },
                ),
                Expanded(
                  child: DesignEntry(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        bodySidePadding,
                        designBodyTopPadding(
                          bodyTopPadding,
                          hasHeroIcon: hasHeroIcon,
                        ),
                        bodySidePadding,
                        20,
                      ),
                      child: body,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, footerBottom),
                  child: footer,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class DesignTopBar extends StatelessWidget {
  const DesignTopBar({
    required this.title,
    this.onBack,
    this.leading,
    this.trailing,
    this.topPadding = 24,
    this.titleMaxWidth,
    this.titleFontSize = 17,
    super.key,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? leading;
  final Widget? trailing;
  final double topPadding;
  final double? titleMaxWidth;
  final double titleFontSize;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(16, topPadding, 16, 10),
    child: Row(
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: 44,
            maxWidth: 44,
            minHeight: 44,
          ),
          child:
              leading ??
              (onBack == null
                  ? const SizedBox(height: 44)
                  : IconButton(
                      tooltip: 'Back',
                      style: IconButton.styleFrom(
                        minimumSize: const Size(44, 44),
                        backgroundColor: AppColors.surface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: onBack,
                      icon: const DesignIcon('back-chevron', 22),
                    )),
        ),
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: titleMaxWidth ?? double.infinity,
              ),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: titleFontSize,
                  height: 1.2,
                  letterSpacing: 0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 44, child: trailing),
      ],
    ),
  );
}

class DesignEntry extends StatelessWidget {
  const DesignEntry({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 480),
      curve: Curves.easeOut,
      child: child,
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 9 * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}

class DesignHeading extends StatelessWidget {
  const DesignHeading(this.text, {this.size = 28, this.align, super.key});
  final String text;
  final double size;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
      fontSize: size,
      letterSpacing: size < 28 ? 0 : null,
    ),
  );
}

class DesignCopy extends StatelessWidget {
  const DesignCopy(
    this.text, {
    this.size = 15,
    this.align,
    this.height,
    this.weight,
    super.key,
  });
  final String text;
  final double size;
  final TextAlign? align;
  final double? height;
  final FontWeight? weight;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: align,
    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: AppColors.muted,
      fontSize: size,
      height: height,
      fontWeight: weight,
    ),
  );
}

class DesignNotice extends StatelessWidget {
  const DesignNotice(this.icon, this.text, {this.subdued = false, super.key});
  final String icon;
  final String text;
  final bool subdued;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: subdued ? AppColors.surface : AppColors.surfaceStrong,
      border: Border.all(color: AppColors.outline),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DesignIcon(icon, 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: subdued ? AppColors.muted : designPink,
              fontSize: 14,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}

class DesignRow extends StatelessWidget {
  const DesignRow({
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
    this.icon,
    this.leading,
    this.verticalPadding = 10,
    this.minHeight = 56,
    this.outlineColor = AppColors.outline,
    super.key,
  });
  final String title;
  final String subtitle;
  final String? icon;
  final Widget? leading;
  final double verticalPadding;
  final double minHeight;
  final Color outlineColor;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.surface,
    shape: RoundedRectangleBorder(
      side: BorderSide(color: outlineColor),
      borderRadius: BorderRadius.circular(16),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: minHeight),
        padding: EdgeInsets.symmetric(
          horizontal: subtitle.isEmpty ? 14 : 15,
          vertical: subtitle.isEmpty ? verticalPadding : verticalPadding + 1,
        ),
        child: Row(
          spacing: 12,
          children: [
            if (leading != null)
              leading!
            else if (icon case final String iconName)
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.surfaceStrong,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DesignIcon(iconName, 20),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: subtitle.isEmpty ? 0 : 2,
                children: [
                  Text(
                    title,
                    style: subtitle.isEmpty
                        ? AppTheme.cardTitle
                        : AppTheme.cardTitle.copyWith(height: 19 / 15),
                  ),
                  if (subtitle.isNotEmpty)
                    DesignCopy(subtitle, size: 13, height: 16 / 13),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              const DesignIcon('row-chevron', 18),
          ],
        ),
      ),
    ),
  );
}

class DesignField extends StatelessWidget {
  const DesignField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboard,
    this.error,
    this.onSubmitted,
    this.inputFormatters,
    this.lines = 1,
    this.fillColor,
    this.textStyle = const TextStyle(fontSize: 16),
    this.verticalPadding = 14,
    this.constraints,
    this.fixedHeight,
    this.contentPadding,
    super.key,
  });
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboard;
  final String? error;
  final ValueChanged<String>? onSubmitted;
  final List<TextInputFormatter>? inputFormatters;
  final int lines;
  final Color? fillColor;
  final TextStyle textStyle;
  final double verticalPadding;
  final BoxConstraints? constraints;
  final double? fixedHeight;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    final fontSize = textStyle.fontSize ?? 16;
    final height = MediaQuery.textScalerOf(context).scale(fontSize) <= fontSize
        ? fixedHeight
        : null;
    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 13,
            letterSpacing: 0,
            fontWeight: FontWeight.w600,
          ),
        ),
        Semantics(
          label: label,
          child: SizedBox(
            height: height,
            child: TextFormField(
              controller: controller,
              keyboardType: keyboard,
              expands: height != null,
              minLines: height == null ? lines : null,
              maxLines: height == null ? lines : null,
              textAlignVertical: height == null ? null : TextAlignVertical.top,
              inputFormatters: inputFormatters,
              onFieldSubmitted: onSubmitted,
              textInputAction: lines == 1
                  ? TextInputAction.done
                  : TextInputAction.newline,
              style: lines > 1
                  ? textStyle.merge(_textAreaValueStyle)
                  : textStyle,
              decoration: InputDecoration(
                hintText: hint,
                constraints: constraints,
                fillColor: fillColor,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppColors.outline,
                    width: 1.5,
                  ),
                ),
                errorText: error,
                contentPadding:
                    contentPadding ??
                    EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: verticalPadding,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class DesignBackdrop extends StatefulWidget {
  const DesignBackdrop({required this.child, super.key});
  final Widget child;

  @override
  State<DesignBackdrop> createState() => _DesignBackdropState();
}

class _DesignBackdropState extends State<DesignBackdrop>
    with SingleTickerProviderStateMixin {
  late final _motion = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _motion.stop();
      _motion.value = .5;
    } else if (!_motion.isAnimating) {
      _motion.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  Widget _wave(String edge, double direction) => AnimatedBuilder(
    animation: _motion,
    child: Stack(
      fit: StackFit.expand,
      children: [
        SvgPicture.asset(
          'assets/icons/wave-$edge.svg',
          fit: BoxFit.cover,
          excludeFromSemantics: true,
        ),
        ImageFiltered(
          imageFilter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Opacity(
            opacity: .68,
            child: SvgPicture.asset(
              'assets/icons/glow-$edge.svg',
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
        ),
      ],
    ),
    builder: (_, layer) {
      final progress = Curves.easeInOut.transform(_motion.value);
      final drift = direction * (progress - .5);
      return Transform.translate(
        offset: Offset(18 * drift, 14 * drift),
        child: Transform.scale(scale: 1.02 + .025 * progress, child: layer),
      );
    },
  );

  @override
  Widget build(BuildContext context) => AppBackdrop(
    child: Stack(
      fit: StackFit.expand,
      children: [_wave('top', 1), _wave('bottom', -1), widget.child],
    ),
  );
}

class DesignMiniLogo extends StatelessWidget {
  const DesignMiniLogo({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      width: 86,
      height: 86,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.rich, AppColors.wine, AppColors.deepPurple],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.hot.withValues(alpha: .5)),
      ),
      child: const DesignIcon('heart-mark', 58),
    ),
  );
}

class DesignPanel extends StatelessWidget {
  const DesignPanel({
    required this.child,
    this.strong = false,
    this.padding = const EdgeInsets.all(16),
    this.bordered = true,
    super.key,
  });
  final Widget child;
  final bool strong;
  final EdgeInsetsGeometry padding;
  final bool bordered;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: strong ? AppColors.surfaceStrong : AppColors.surface,
      border: bordered ? Border.all(color: AppColors.outline) : null,
      borderRadius: BorderRadius.circular(20),
    ),
    child: child,
  );
}

class DesignPill extends StatelessWidget {
  const DesignPill(
    this.label, {
    this.onPressed,
    this.selected,
    this.accentSelection = true,
    this.primary = false,
    this.transparent = false,
    this.fill = AppColors.surface,
    super.key,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool? selected;
  final bool accentSelection;
  final bool primary;
  final bool transparent;
  final Color fill;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    button: onPressed != null,
    child: Material(
      color: transparent
          ? Colors.transparent
          : selected == true && !accentSelection
          ? AppColors.dark
          : fill,
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: ShapeDecoration(
          gradient: primary || (selected == true && accentSelection)
              ? AppColors.actionGradient
              : null,
          shape: const StadiumBorder(),
        ),
        child: InkWell(
          onTap: onPressed,
          customBorder: const StadiumBorder(),
          child: Container(
            constraints: const BoxConstraints(minHeight: 34),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                height: 1.85,
                color: AppColors.text,
                fontWeight: FontWeight.w600,
                letterSpacing: 0,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Future<String?> editDesignText(
  BuildContext context, {
  required String title,
  required String initialValue,
}) => showDialog<String>(
  context: context,
  builder: (context) =>
      _DesignTextDialog(title: title, initialValue: initialValue),
);

const _textAreaValueStyle = TextStyle(
  color: AppColors.text,
  fontWeight: FontWeight.w600,
  fontVariations: [FontVariation('wght', 600)],
);

class _DesignTextDialog extends StatefulWidget {
  const _DesignTextDialog({required this.title, required this.initialValue});
  final String title;
  final String initialValue;

  @override
  State<_DesignTextDialog> createState() => _DesignTextDialogState();
}

class _DesignTextDialogState extends State<_DesignTextDialog> {
  late final _controller = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: TextField(
      controller: _controller,
      style: _textAreaValueStyle,
      minLines: 2,
      maxLines: 4,
      autofocus: true,
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
      TextButton(
        onPressed: () => Navigator.pop(context, _controller.text.trim()),
        child: const Text('Save'),
      ),
    ],
  );
}

class DesignSwitch extends StatelessWidget {
  const DesignSwitch({
    required this.enabled,
    this.locked = false,
    this.greyOff = false,
    this.darkOnKnob = false,
    this.onTrackColor,
  });
  final bool darkOnKnob;
  final Color? onTrackColor;
  final bool greyOff;
  final bool locked;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 26,
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(13),
      color: locked
          ? const Color(0xff84224f)
          : (enabled
                ? onTrackColor
                : greyOff
                ? AppColors.outline
                : AppColors.deepPurple),
      gradient: enabled && !locked && onTrackColor == null
          ? AppColors.actionGradient
          : null,
    ),
    child: AnimatedAlign(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 170),
      alignment: enabled ? Alignment.centerRight : Alignment.centerLeft,
      child: CircleAvatar(
        radius: 10,
        backgroundColor: locked || (greyOff && !enabled)
            ? const Color(0xff998992)
            : enabled && darkOnKnob
            ? (onTrackColor == null ? AppColors.wine : AppColors.surface)
            : AppColors.text,
      ),
    ),
  );
}

class DesignProgress extends StatelessWidget {
  const DesignProgress(
    this.label,
    this.detail,
    this.fraction, {
    this.labelHeight,
    this.labelSize = 13,
    this.detailSize = 13,
    this.labelWeight = FontWeight.w600,
    this.headerGap = 6,
    this.solidBar = false,
    super.key,
  });
  final String label;
  final String detail;
  final double fraction;
  final double? labelHeight;
  final double labelSize;
  final double detailSize;
  final FontWeight labelWeight;
  final double headerGap;
  final bool solidBar;

  @override
  Widget build(BuildContext context) => Column(
    spacing: headerGap,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        mainAxisAlignment: label.isEmpty
            ? MainAxisAlignment.end
            : MainAxisAlignment.spaceBetween,
        spacing: 8,
        children: [
          if (label.isNotEmpty)
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: labelSize,
                  height: labelHeight,
                  fontWeight: labelWeight,
                  letterSpacing: 0,
                ),
              ),
            ),
          Flexible(
            child: Text(
              detail,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: detailSize,
                height: labelHeight,
                color: AppColors.hot,
                fontWeight: labelWeight,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
      Semantics(
        label: label,
        value: detail,
        child: Container(
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            widthFactor: fraction,
            alignment: Alignment.centerLeft,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: solidBar ? null : AppColors.actionGradient,
                color: solidBar ? AppColors.hot : null,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

class DesignRadioCard extends StatelessWidget {
  const DesignRadioCard(
    this.label, {
    required this.selected,
    required this.onTap,
    this.detail,
    super.key,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? detail;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    inMutuallyExclusiveGroup: true,
    child: Material(
      color: selected ? AppColors.surfaceStrong : AppColors.surface,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: selected ? AppColors.hot : AppColors.outline,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      label,
                      style: AppTheme.cardTitle.copyWith(height: 19 / 15),
                    ),
                    if (detail != null)
                      DesignCopy(detail!, size: 13, height: 16 / 13),
                  ],
                ),
              ),
              Container(
                width: 22,
                height: 22,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.hot : AppColors.outline,
                    width: 2,
                  ),
                ),
                child: selected
                    ? const DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: AppColors.actionGradient,
                        ),
                        child: SizedBox.square(dimension: 12),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class DesignStatusBadge extends StatelessWidget {
  const DesignStatusBadge(
    this.icon, {
    this.topMargin = 5,
    this.gradient,
    super.key,
  });
  final String icon;
  final double topMargin;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) => Container(
    margin: EdgeInsets.only(top: topMargin),
    width: 104,
    height: 104,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.surfaceStrong,
      gradient: gradient,
      shape: BoxShape.circle,
      border: Border.all(color: const Color(0x55ff168b)),
    ),
    child: DesignIcon(icon, 43),
  );
}

class DesignStatusHero extends StatelessWidget {
  const DesignStatusHero({
    required this.icon,
    required this.title,
    required this.detail,
    this.detailSize = 15,
    this.badgeTopMargin = 5,
    this.badgeGradient,
    super.key,
  });
  final double badgeTopMargin;
  final double detailSize;
  final Gradient? badgeGradient;
  final String icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 14,
    children: [
      DesignStatusBadge(
        icon,
        topMargin: badgeTopMargin,
        gradient: badgeGradient,
      ),
      Column(
        spacing: 8,
        children: [
          DesignHeading(title, align: TextAlign.center),
          DesignCopy(detail, align: TextAlign.center, size: detailSize),
        ],
      ),
    ],
  );
}

class ScreenColumn extends StatelessWidget {
  const ScreenColumn({required this.children, this.gap = 14, super.key});
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => Column(
    spacing: gap,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: children,
  );
}

class DesignDashedBorder extends CustomPainter {
  const DesignDashedBorder();

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(1),
          const Radius.circular(16),
        ),
      );
    final paint = Paint()
      ..color = AppColors.hot
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    for (final metric in outline.computeMetrics()) {
      for (double start = 0; start < metric.length; start += 8) {
        final end = (start + 4).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(start, end), paint);
      }
    }
  }

  @override
  bool shouldRepaint(DesignDashedBorder oldDelegate) => false;
}

class DesignSectionLabel extends StatelessWidget {
  const DesignSectionLabel(this.label, {super.key});
  final String label;

  @override
  Widget build(BuildContext context) =>
      DesignCopy(label, size: 14, weight: FontWeight.w600, height: 1.25);
}
