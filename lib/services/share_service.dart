import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class ShareService {
  /// Share teks ke semua aplikasi (WhatsApp, Email, dll)
  static Future<void> shareText(String text) async {
    await Share.share(text);
  }

  /// Share ke WhatsApp langsung
  static Future<void> shareToWhatsApp(String text) async {
    final url = Uri.parse('https://wa.me/?text=${Uri.encodeComponent(text)}');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Tidak bisa buka WhatsApp';
    }
  }

  /// Share via Email (buka email app)
  static Future<void> shareToEmail({String? subject, required String body}) async {
    final emailUri = Uri(
      scheme: 'mailto',
      path: '',
      query: 'subject=${Uri.encodeComponent(subject ?? 'QR Data')}&body=${Uri.encodeComponent(body)}',
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Tidak bisa buka aplikasi email';
    }
  }
}
