import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'sheet_spec.dart';

class SheetLaunch {
  const SheetLaunch({
    this.title,
    this.detail,
    this.note,
    this.person,
    this.choice,
  });
  final String? title;
  final String? detail;
  final String? note;
  final String? person;
  final String? choice;
}

Future<SheetResult?> openDesignSheet(
  BuildContext context,
  int number, {
  String? title,
  String? detail,
  String? note,
  String? person,
  String? choice,
}) => context.push<SheetResult>(
  '/sheets/sh-${number.toString().padLeft(2, '0')}',
  extra: SheetLaunch(
    title: title,
    detail: detail,
    note: note,
    person: person,
    choice: choice,
  ),
);
