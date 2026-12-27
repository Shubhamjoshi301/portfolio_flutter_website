import 'package:url_launcher/url_launcher.dart';

/// Centralizes external URL launching used by the portfolio UI.
class ExternalLinks {
  ExternalLinks._();

  static final Uri resume = Uri.parse(
    'https://drive.google.com/file/d/1IvyDU8lSFC4U54Ioeyz1Lbhc1MbH9tMd/view?usp=sharing',
  );

  static Future<void> open(Uri uri) async {
    if (!await launchUrl(uri)) {
      throw StateError('Could not open $uri');
    }
  }
}
