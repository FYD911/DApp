import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';

class OtpBoxes extends StatefulWidget {
  const OtpBoxes({
    required this.onChanged,
    required this.onSubmitted,
    super.key,
  });
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;

  @override
  State<OtpBoxes> createState() => _OtpBoxesState();
}

class _OtpBoxesState extends State<OtpBoxes> {
  // An invisible character lets software keyboards delete an empty cell.
  static const _empty = '\u200b';
  final _controllers = List.generate(
    6,
    (_) => TextEditingController(text: _empty),
  );
  final _focus = List.generate(6, (_) => FocusNode());
  final _digits = List.filled(6, '');

  void _set(int index, String digit) {
    _digits[index] = digit;
    final text = digit.isEmpty ? _empty : digit;
    _controllers[index].value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _notify() {
    widget.onChanged(
      _digits.every((digit) => digit.isNotEmpty) ? _digits.join() : '',
    );
  }

  void _backspace(int index) {
    final wasEmpty = _digits[index].isEmpty;
    _set(index, '');
    if (wasEmpty && index > 0) {
      _set(index - 1, '');
      _focus[index - 1].requestFocus();
    }
    _notify();
  }

  void _change(int index, String input) {
    final digits = input.replaceAll(RegExp('[^0-9]'), '');
    if (input.isEmpty) {
      _backspace(index);
      return;
    }
    if (digits.isEmpty) {
      _set(index, '');
      _notify();
      return;
    }

    var cursor = index;
    for (final digit in digits.split('')) {
      if (cursor == _controllers.length) break;
      _set(cursor, digit);
      cursor++;
    }
    if (cursor < _focus.length) _focus[cursor].requestFocus();
    _notify();
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focus) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    spacing: 6,
    children: List.generate(6, (index) {
      return Flexible(
        child: SizedBox(
          width: 46,
          height: 56,
          child: Focus(
            canRequestFocus: false,
            onKeyEvent: (_, event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.backspace) {
                _backspace(index);
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Semantics(
              label: 'Code digit ${index + 1}',
              child: TextField(
                key: ValueKey('otp-$index'),
                controller: _controllers[index],
                focusNode: _focus[index],
                keyboardType: TextInputType.number,
                textInputAction: index == 5
                    ? TextInputAction.done
                    : TextInputAction.next,
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.zero,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.outline,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.hot,
                      width: 1.5,
                    ),
                  ),
                ),
                onTap: () {
                  final controller = _controllers[index];
                  if (_digits[index].isNotEmpty) {
                    controller.selection = TextSelection(
                      baseOffset: 0,
                      extentOffset: controller.text.length,
                    );
                  }
                },
                onChanged: (input) => _change(index, input),
                onSubmitted: (_) {
                  if (index == 5) {
                    widget.onSubmitted();
                  } else {
                    _focus[index + 1].requestFocus();
                  }
                },
              ),
            ),
          ),
        ),
      );
    }),
  );
}
