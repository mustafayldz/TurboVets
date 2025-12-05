import 'package:hive_flutter/hive_flutter.dart';
import '../models/message.dart';

class MessageService {
  static const String _boxName = 'messages';

  static Box<Message> get _box => Hive.box<Message>(_boxName);

  static List<Message> getMessages() {
    return _box.values.toList();
  }

  static Future<void> addMessage(Message message) async {
    await _box.add(message);
  }

  static Future<void> clearMessages() async {
    await _box.clear();
  }

  static int get messageCount => _box.length;
}
