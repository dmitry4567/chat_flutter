import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';

class GetMessages implements UseCaseWithoutParams<List<MessageEntity>> {
  final ChatRepository repository;

  const GetMessages({required this.repository});

  @override
  ResultFuture<List<MessageEntity>> call() async => repository.getMessages();
}
