import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../models/qr_history.dart';
import '../services/share_service.dart';


class QRTile extends StatelessWidget {
  final QRHistoryItem item;

  const QRTile({super.key, required this.item});

  void _launchIfUrl(BuildContext context) async {
    final Uri? uri = Uri.tryParse(item.data);
    if (uri != null && (await canLaunchUrl(uri))) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data bukan URL valid')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        item.type == 'scan' ? Icons.qr_code_scanner : Icons.qr_code,
        color: item.type == 'scan' ? Colors.green : Colors.blue,
      ),
      title: Text(item.data, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        '${item.type.toUpperCase()} - ${item.timestamp}',
        style: const TextStyle(fontSize: 12),
      ),
      trailing: PopupMenuButton<String>(
        onSelected: (value) {
          switch (value) {
            case 'open':
              _launchIfUrl(context);
              break;
            case 'share':
              ShareService.shareText(item.data);
              break;
            case 'whatsapp':
              ShareService.shareToWhatsApp(item.data);
              break;
            case 'email':
              ShareService.shareToEmail(body: item.data);
              break;
          }
        },
        itemBuilder: (context) => const [
          PopupMenuItem(
            value: 'open',
            child: Text('Buka (jika URL)'),
          ),
          PopupMenuItem(
            value: 'share',
            child: Text('Share Umum'),
          ),
          PopupMenuItem(
            value: 'whatsapp',
            child: Text('Share via WhatsApp'),
          ),
          PopupMenuItem(
            value: 'email',
            child: Text('Kirim via Email'),
          ),
        ],
      ),
    );
  }
}
