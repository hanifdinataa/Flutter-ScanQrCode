import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../services/share_service.dart';
import '../services/storage_service.dart';
import '../models/qr_history.dart';

class GeneratePage extends StatefulWidget {
  const GeneratePage({super.key});

  @override
  State<GeneratePage> createState() => _GeneratePageState();
}

class _GeneratePageState extends State<GeneratePage> {
  final TextEditingController _textController = TextEditingController();

  String? _qrData;

  void _generateQR() {
    final text = _textController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _qrData = text;
      });

      // Simpan ke history
      StorageService.addToHistory(QRHistoryItem(
        data: text,
        timestamp: DateTime.now(),
        type: 'generate',
      ));
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Widget _buildShareButtons() {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () => ShareService.shareText(_qrData!),
          icon: const Icon(Icons.share),
          label: const Text('Share Umum'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: () => ShareService.shareToWhatsApp(_qrData!),
          icon: const Icon(Icons.send),
          label: const Text('Kirim via WhatsApp'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: () => ShareService.shareToEmail(body: _qrData!),
          icon: const Icon(Icons.email),
          label: const Text('Kirim via Email'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: null, // nonaktif karena Screenshot tidak tersedia
          icon: const Icon(Icons.image),
          label: const Text('Share Gambar QR (nonaktif)'),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: null, // nonaktif karena Screenshot tidak tersedia
          icon: const Icon(Icons.save_alt),
          label: const Text('Simpan sebagai Gambar (nonaktif)'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generate QR Code')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Masukkan teks / link',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _generateQR,
              icon: const Icon(Icons.qr_code),
              label: const Text('Generate'),
            ),
            const SizedBox(height: 20),
            if (_qrData != null)
              Column(
                children: [
                  QrImageView(
                    data: _qrData!,
                    version: QrVersions.auto,
                    size: 200.0,
                  ),
                  const SizedBox(height: 20),
                  _buildShareButtons(),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
