import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../widgets/localized_copy.dart';
import '../widgets/primary_button.dart';
import '../widgets/safety_banner.dart';

/// Your Zapier chatbot id (taken from your embed script).
const String kZapierChatbotId = 'cmxlnu72x001knur47uj2qju4';

/// OPTIONAL. If the embed below shows a blank page, publish your chatbot as a
/// Zapier page, paste that page link here (https://...), and the app will open
/// it instead. Leave it empty to use the embed script.
const String kZapierChatPageUrl = '';

/// Naseeha AI chat. The chatbot itself runs on Zapier and is shown inside the app.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  WebViewController? _controller;
  Color? _background;
  bool _loading = true;
  bool _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (kIsWeb) return;
    final background = Theme.of(context).scaffoldBackgroundColor;
    if (_controller == null) {
      _background = background;
      _controller = _buildController(background);
      _load();
    } else if (_background != background) {
      // Light/dark mode changed: repaint the chat page to match.
      _background = background;
      _controller!.setBackgroundColor(background);
      _load();
    }
  }

  WebViewController _buildController(Color background) {
    return WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(background)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (mounted) {
              setState(() {
                _loading = true;
                _failed = false;
              });
            }
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (error) {
            if ((error.isForMainFrame ?? true) && mounted) {
              setState(() {
                _failed = true;
                _loading = false;
              });
            }
          },
          onNavigationRequest: _onNavigation,
        ),
      );
  }

  /// Keep the chat inside the app. Other links open in the phone's browser.
  NavigationDecision _onNavigation(NavigationRequest request) {
    final uri = Uri.tryParse(request.url);
    final host = uri?.host ?? '';
    final pageHost = Uri.tryParse(kZapierChatPageUrl)?.host ?? '';
    final isInternal =
        !request.isMainFrame ||
        request.url.startsWith('about:') ||
        request.url.startsWith('data:') ||
        host.endsWith('zapier.com') ||
        host.endsWith('zapier.app') ||
        (pageHost.isNotEmpty && host == pageHost);
    if (isInternal) return NavigationDecision.navigate;
    if (uri != null && uri.scheme == 'https') {
      launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    return NavigationDecision.prevent;
  }

  void _load() {
    final controller = _controller;
    if (controller == null) return;
    _loading = true;
    _failed = false;
    if (kZapierChatPageUrl.isNotEmpty) {
      controller.loadRequest(Uri.parse(kZapierChatPageUrl));
    } else {
      controller.loadHtmlString(
        _html(_hex(_background ?? Colors.white)),
        baseUrl: 'https://interfaces.zapier.com/',
      );
    }
  }

  void _reload() {
    setState(_load);
  }

  String _hex(Color color) =>
      '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

  /// Your Zapier embed, sized to fill the screen.
  String _html(String background) => '''
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
<style>
  html, body { margin: 0; padding: 0; height: 100%; background: $background; overflow: hidden; }
</style>
<script async type="module" src="https://interfaces.zapier.com/assets/web-components/zapier-interfaces/zapier-interfaces.esm.js"></script>
</head>
<body>
<script>
  var chatbot = document.createElement('zapier-interfaces-chatbot-embed');
  chatbot.setAttribute('is-popup', 'false');
  chatbot.setAttribute('chatbot-id', '$kZapierChatbotId');
  chatbot.setAttribute('height', window.innerHeight + 'px');
  chatbot.setAttribute('width', window.innerWidth + 'px');
  document.body.appendChild(chatbot);
</script>
</body>
</html>
''';

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    Widget content;
    if (kIsWeb || _controller == null) {
      content = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            localizedCopy(
              context,
              'Naseeha AI chat is available in the mobile app.',
              'نصیحت اے آئی چیٹ موبائل ایپ میں دستیاب ہے۔',
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else if (_failed) {
      content = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                localizedCopy(
                  context,
                  'The chat could not load. Please check your internet and try again.',
                  'چیٹ لوڈ نہیں ہو سکی۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: localizedCopy(context, 'Try again', 'دوبارہ کوشش کریں'),
                onPressed: _reload,
              ),
            ],
          ),
        ),
      );
    } else {
      content = Stack(
        children: [
          WebViewWidget(controller: _controller!),
          if (_loading) const LinearProgressIndicator(minHeight: 3),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.chat),
        actions: [
          IconButton(
            tooltip: localizedCopy(context, 'New chat', 'نئی گفتگو'),
            onPressed: kIsWeb ? null : _reload,
            icon: const Icon(Icons.add_comment_outlined),
          ),
          IconButton(
            tooltip: strings.home,
            onPressed: () => context.go(Routes.home),
            icon: const Icon(Icons.home_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: SafetyBanner(
                message: localizedCopy(
                  context,
                  'If you or someone else is in danger, get help now.',
                  'اگر آپ یا کوئی اور خطرے میں ہے تو ابھی مدد حاصل کریں۔',
                ),
                onTap: () => context.push(Routes.emergency),
              ),
            ),
            Expanded(child: content),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
              child: Text(
                localizedCopy(
                  context,
                  'AI can make mistakes. For serious matters, ask a qualified scholar or professional.',
                  'اے آئی سے غلطی ہو سکتی ہے۔ سنجیدہ معاملات میں مستند عالم یا ماہر سے پوچھیں۔',
                ),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}