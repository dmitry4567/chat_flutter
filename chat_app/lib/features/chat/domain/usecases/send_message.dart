import 'package:chat_app/core/usecase/usecase.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';

class SendMessage implements UseCaseWithParams<void, SendMessageParams> {
  final ChatRepository repository;

  const SendMessage({required this.repository});

  @override
  ResultFuture<void> call(SendMessageParams params) async =>
      repository.sendMessage(message: params.message);
}

class SendMessageParams {
  final String message;

  const SendMessageParams({required this.message});
}
