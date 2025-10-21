import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';

class ListenToConnectionState {
  final ChatRepository repository;

  ListenToConnectionState(this.repository);

  Stream<ConnectionState> call() {
    return repository.connectionStateStream;
  }
}