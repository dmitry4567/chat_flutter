import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';

class ListenToMessages {
  final ChatRepository repository;

  ListenToMessages(this.repository);

  Stream<MessageEntity> call() {
    return repository.messageStream;
  }
}