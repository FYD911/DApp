import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppButton extends StatelessWidget {
  const AppButton(
    this.label, {
    required this.onPressed,
    this.primary = true,
    super.key,
  });
  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: primary ? AppColors.actionGradient : null,
      borderRadius: BorderRadius.circular(16),
    ),
    child: TextButton(
      style: TextButton.styleFrom(
        foregroundColor: primary ? AppColors.text : AppColors.hot,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
      onPressed: onPressed,
      child: Text(label, textAlign: TextAlign.center),
    ),
  );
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
