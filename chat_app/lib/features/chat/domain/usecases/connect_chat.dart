import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';

class ConnectChat implements UseCaseWithoutParams<void> {
  final ChatRepository repository;

  const ConnectChat({required this.repository});

  @override
  ResultFuture<void> call() async =>
      repository.connect();
}