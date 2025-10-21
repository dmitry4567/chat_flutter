// chat_repository.dart
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';

abstract class ChatRepository {
  Stream<ConnectionState> get connectionStateStream;
  Stream<MessageEntity> get messageStream;
  
  ResultVoid connect();
  ResultFuture<List<MessageEntity>> getMessages();
  ResultVoid sendMessage({required String message});
  Future<void> closeConnection();
}