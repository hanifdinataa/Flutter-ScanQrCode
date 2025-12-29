import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/qr_history.dart';
import '../widgets/qr_tile.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<QRHistoryItem> historyList = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> rawList = prefs.getStringList('qr_history') ?? [];

    setState(() {
      historyList = rawList
          .map((json) => QRHistoryItem.fromJsonString(json))
          .toList()
          .reversed
          .toList(); // ditampilkan terbaru dulu
    });
  }

  Future<void> _clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('qr_history');
    setState(() => historyList.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          if (historyList.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Hapus Semua History?'),
                    content: const Text('Tindakan ini tidak bisa dibatalkan.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Batal'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('Hapus'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await _clearHistory();
                }
              },
            )
        ],
      ),
      body: historyList.isEmpty
          ? const Center(child: Text('Belum ada history.'))
          : ListView.builder(
              itemCount: historyList.length,
              itemBuilder: (context, index) {
                final item = historyList[index];
                return QRTile(item: item);
              },
            ),
    );
  }
}
