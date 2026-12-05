import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const DatingToMarry());

const _background = Color(0xff190719);
const _home = 'assets/ui/index.html';

class DatingToMarry extends StatelessWidget {
  const DatingToMarry({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Dating to Marry',
    debugShowCheckedModeBanner: false,
    theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: _background),
    home: const DemoScreen(),
  );
}

class DemoScreen extends StatefulWidget {
  const DemoScreen({super.key});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  late final WebViewController _controller;
  bool _failed = false;
  bool _handlingBack = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController();
    _load();
  }

  Future<void> _load() async {
    try {
      await _controller.setBackgroundColor(_background);
      await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
      await _controller.setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri != null &&
                uri.scheme == 'file' &&
                uri.path.endsWith('/flutter_assets/$_home')) {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
          onWebResourceError: (error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() => _failed = true);
            }
          },
        ),
      );
      await _controller.loadFlutterAsset(_home);
    } on Exception {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _back() async {
    if (_handlingBack) return;
    _handlingBack = true;
    try {
      if (!_failed && await _controller.canGoBack()) {
        await _controller.goBack();
      } else if (mounted) {
        await SystemNavigator.pop();
      }
    } finally {
      _handlingBack = false;
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _back();
    },
    child: Scaffold(
      body: SafeArea(
        child: _failed
            ? Center(
                child: FilledButton(
                  onPressed: () {
                    setState(() => _failed = false);
                    _load();
                  },
                  child: const Text('Reload demo'),
                ),
              )
            : WebViewWidget(controller: _controller),
      ),
    ),
  );
}
