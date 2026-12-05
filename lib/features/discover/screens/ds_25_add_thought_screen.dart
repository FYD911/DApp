import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds25AddThoughtScreen extends ConsumerStatefulWidget {
  const Ds25AddThoughtScreen({super.key});
  @override
  ConsumerState<Ds25AddThoughtScreen> createState() =>
      _Ds25AddThoughtScreenState();
}

class _Ds25AddThoughtScreenState extends ConsumerState<Ds25AddThoughtScreen> {
  final _controller = TextEditingController(
    text: 'The barista remembered my order.',
  );
  Uint8List? _image;
  String? _filename;
  String? _error;
  bool _picking = false;

  Future<void> _pick() async {
    if (_picking) return;
    if (_image != null) {
      setState(() {
        _image = null;
        _filename = null;
      });
      return;
    }
    setState(() => _picking = true);
    try {
      final selected = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
      );
      if (selected == null || !mounted) return;
      if (await selected.length() > 5 * 1024 * 1024) {
        if (mounted) showDiscoverMessage(context, 'Choose a photo under 5 MB.');
        return;
      }
      final bytes = await selected.readAsBytes();
      if (!mounted) return;
      setState(() {
        _image = bytes;
        _filename = selected.name;
      });
    } on Exception {
      if (mounted)
        showDiscoverMessage(context, 'The photo could not be opened.');
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  void _share() {
    final text = _controller.text.trim();
    if (text.isEmpty || text.length > 280) {
      setState(
        () => _error = text.isEmpty
            ? 'Write a thought first.'
            : 'Use 280 characters or fewer.',
      );
      return;
    }
    ref.read(passingThoughtProvider.notifier).state = PassingThought(
      text,
      _image,
      DateTime.now(),
    );
    context.go(discoverHome);
    showDiscoverMessage(context, 'Passing thought shared');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Add a passing thought',
    body: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        const DesignHeading("This week's thought"),
        const DesignCopy('What made you smile this week?'),
        DesignField(
          label: 'Your thought',
          hint: '',
          verticalPadding: 12,
          fixedHeight: 109,
          controller: _controller,
          lines: 4,
          error: _error,
        ),
        DesignRow(
          verticalPadding: 7.5,
          minHeight: 51,
          title: _image == null ? 'Add a photo' : 'Remove photo',
          subtitle: _filename ?? (_picking ? 'Opening photos…' : 'Optional'),
          onTap: _picking ? null : _pick,
        ),
        const DesignCopy('Lasts 7 days. Share yours to see others.', size: 13),
      ],
    ),
    footer: AppButton('Done', onPressed: _share),
  );
}
