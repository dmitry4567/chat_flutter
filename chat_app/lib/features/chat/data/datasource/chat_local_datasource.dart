import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:hive/hive.dart';

abstract class ChatLocalDataSource {
  List<MessageEntity> loadCachedMessages();
  Future<void> addMessageToCache({required MessageEntity message});
  Future<void> syncMessages({required List<MessageEntity> freshMessages});
}

class ChatLocalDatasourceImpl implements ChatLocalDataSource {
  const ChatLocalDatasourceImpl({required this.boxMessage});

  final Box<MessageEntity> boxMessage;

  @override
  List<MessageEntity> loadCachedMessages() {
    final messages = boxMessage.values.toList();
    messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));

    return messages;
  }

  @override
  Future<void> addMessageToCache({required MessageEntity message}) async {
    await boxMessage.put(message.id, message);
  }

  @override
  Future<void> syncMessages({
    required List<MessageEntity> freshMessages,
  }) async {
    final Map<String, MessageEntity> map = {
      for (var msg in freshMessages) msg.id: msg,
    };

    await boxMessage.clear();
    await boxMessage.putAll(map);
  }
}
