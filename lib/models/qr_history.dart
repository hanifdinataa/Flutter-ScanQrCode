import 'dart:convert';

class QRHistoryItem {
  final String data;
  final DateTime timestamp;
  final String type; // 'scan' atau 'generate'

  QRHistoryItem({
    required this.data,
    required this.timestamp,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
        'data': data,
        'timestamp': timestamp.toIso8601String(),
        'type': type,
      };

  factory QRHistoryItem.fromJson(Map<String, dynamic> json) {
    return QRHistoryItem(
      data: json['data'],
      timestamp: DateTime.parse(json['timestamp']),
      type: json['type'],
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory QRHistoryItem.fromJsonString(String jsonString) =>
      QRHistoryItem.fromJson(jsonDecode(jsonString));
}
