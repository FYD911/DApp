import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    required this.onPressed,
    this.primary = true,
    this.outlined = false,
    this.filled = false,
    this.minHeight,
    this.leading,
    this.leftAligned = false,
    super.key,
  });
  final String label;
  final VoidCallback onPressed;
  final bool primary;
  final bool outlined;
  final bool filled;
  final double? minHeight;
  final Widget? leading;
  final bool leftAligned;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(primary ? 999 : 16);
    final text = Text(
      label,
      textAlign: leftAligned ? TextAlign.start : TextAlign.center,
      style: const TextStyle(letterSpacing: 0),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: primary ? AppColors.actionGradient : null,
        color: filled
            ? AppColors.surfaceStrong
            : (outlined ? AppColors.surface : null),
        border: outlined
            ? Border.all(color: AppColors.outline, width: 1.5)
            : null,
        borderRadius: radius,
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          foregroundColor: primary || outlined || filled
              ? AppColors.text
              : AppColors.hot,
          minimumSize: Size(double.infinity, minHeight ?? (primary ? 50 : 52)),
          padding: leftAligned
              ? const EdgeInsets.symmetric(horizontal: 21, vertical: 4)
              : null,
          alignment: leftAligned ? Alignment.centerLeft : Alignment.center,
          visualDensity: primary || minHeight != null
              ? VisualDensity.standard
              : null,
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            height: leftAligned ? 21 / 16 : null,
            letterSpacing: 0,
          ),
        ),
        onPressed: onPressed,
        child: leading == null
            ? text
            : Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8,
                children: [
                  leading!,
                  Flexible(child: text),
                ],
              ),
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    required this.onChanged,
    this.initialValue,
    this.hint,
    this.keyboardType,
    this.length,
    super.key,
  });
  final String label;
  final ValueChanged<String> onChanged;
  final String? initialValue;
  final String? hint;
  final TextInputType? keyboardType;
  final int? length;

  @override
  Widget build(BuildContext context) => TextFormField(
    initialValue: initialValue,
    decoration: InputDecoration(labelText: label, hintText: hint),
    keyboardType: keyboardType,
    maxLength: length,
    textInputAction: TextInputAction.next,
    onChanged: onChanged,
  );
}

class AppCard extends StatelessWidget {
  const AppCard({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppColors.outline),
    ),
    child: child,
  );
}

class AppBackdrop extends StatelessWidget {
  const AppBackdrop({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.wine, AppColors.dark, AppColors.wine],
      ),
    ),
    child: child,
  );
}
