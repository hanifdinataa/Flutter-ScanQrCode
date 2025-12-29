import 'package:shared_preferences/shared_preferences.dart';
import '../models/qr_history.dart';

class StorageService {
  static const String _key = 'qr_history';

  /// Tambahkan item ke history
  static Future<void> addToHistory(QRHistoryItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> history =
        prefs.getStringList(_key) ?? [];

    history.add(item.toJsonString());

    await prefs.setStringList(_key, history);
  }

  /// Ambil seluruh history
  static Future<List<QRHistoryItem>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> rawList = prefs.getStringList(_key) ?? [];

    return rawList.map((json) => QRHistoryItem.fromJsonString(json)).toList();
  }

  /// Hapus seluruh history
  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
