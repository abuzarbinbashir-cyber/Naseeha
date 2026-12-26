import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets/localized_copy.dart';

/// Opens a secure (https) link in the phone's browser or PDF viewer.
/// Shows a friendly message if the link is missing or cannot be opened.
Future<void> openExternalLink(BuildContext context, String? url) async {
  final messenger = ScaffoldMessenger.of(context);
  final comingSoon = localizedCopy(
    context,
    'This will be available soon.',
    'یہ جلد دستیاب ہوگا۔',
  );
  final failed = localizedCopy(
    context,
    'Could not open this link.',
    'یہ لنک نہیں کھل سکا۔',
  );

  final uri = url == null ? null : Uri.tryParse(url.trim());
  if (uri == null || uri.scheme != 'https') {
    messenger.showSnackBar(SnackBar(content: Text(comingSoon)));
    return;
  }

  try {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
  }
}