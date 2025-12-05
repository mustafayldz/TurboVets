import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:hive_flutter/hive_flutter.dart';

part 'message.g.dart';

@HiveType(typeId: 0)
enum MessageSender {
  @HiveField(0)
  user,
  @HiveField(1)
  agent,
}

@HiveType(typeId: 1)
class Message extends HiveObject {
  @HiveField(0)
  final String text;

  @HiveField(1)
  final MessageSender sender;

  @HiveField(2)
  final DateTime timestamp;

  @HiveField(3)
  final String? imageBase64;

  Message({
    required this.text,
    required this.sender,
    required this.timestamp,
    this.imageBase64,
  });

  static Future<String?> fileToBase64(String? filePath) async {
    if (filePath == null) return null;
    try {
      final file = File(filePath);
      final bytes = await file.readAsBytes();
      return base64Encode(bytes);
    } catch (e) {
      return null;
    }
  }

  Uint8List? get imageBytes {
    if (imageBase64 == null) return null;
    try {
      return base64Decode(imageBase64!);
    } catch (e) {
      return null;
    }
  }

  bool get hasImage => imageBase64 != null && imageBase64!.isNotEmpty;
}
