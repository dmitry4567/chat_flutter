import 'package:chat_app/core/failures/exceptions.dart';
import 'package:chat_app/core/failures/failures.dart';
import 'package:chat_app/core/network/network_info.dart';
import 'package:chat_app/core/utils/typedefs.dart';
import 'package:chat_app/features/chat/data/datasource/chat_local_datasource.dart';
import 'package:chat_app/features/chat/data/datasource/chat_remote_datasource.dart';
import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:chat_app/features/chat/domain/repository/chat_repostiory.dart';
import 'package:dartz/dartz.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatLocalDataSource chatLocalDataSource;
  final ChatRemoteDataSource chatRemoteDataSource;
  final ChatSocketDataSource chatSocketDataSource;
  final NetworkInfo networkInfo;

  ChatRepositoryImpl({
    required this.chatLocalDataSource,
    required this.chatRemoteDataSource,
    required this.chatSocketDataSource,
    required this.networkInfo,
  }) {
    _setupMessageCaching();
  }

  void _setupMessageCaching() {
    chatSocketDataSource.messageStream.listen((message) {
      chatLocalDataSource.addMessageToCache(message: message);
    });
  }

  @override
  Stream<ConnectionState> get connectionStateStream =>
      chatSocketDataSource.connectionStateStream;

  @override
  Stream<MessageEntity> get messageStream => chatSocketDataSource.messageStream;

  @override
  ResultVoid connect() async {
    if (await networkInfo.isConnected) {
      try {
        await chatSocketDataSource.connect();

        return const Right(null);
      } on APIException catch (e) {
        return Left(ApiFailure.fromException(e));
      } on SocketException catch (e) {
        return Left(SocketFailure(message: e.message));
      }
    } else {
      return const Left(NoInternetFailure());
    }
  }

  @override
  ResultFuture<List<MessageEntity>> getMessages() async {
    final cachedMessages = chatLocalDataSource.loadCachedMessages();

    if (await networkInfo.isConnected) {
      try {
        final freshMessages = await chatRemoteDataSource.getChatMessages();

        await chatLocalDataSource.syncMessages(freshMessages: freshMessages);

        return Right(freshMessages);
      } on APIException catch (e) {
        return cachedMessages.isNotEmpty
            ? Right(cachedMessages)
            : Left(ApiFailure.fromException(e));
      }
    } else {
      return cachedMessages.isNotEmpty
          ? Right(cachedMessages)
          : const Left(NoInternetFailure());
    }
  }

  @override
  ResultVoid sendMessage({required String message}) async {
    if (!await networkInfo.isConnected) {
      return const Left(NoInternetFailure());
    }

    try {
      await chatSocketDataSource.sendMessage(message: message);

      return const Right(null);
    } on SocketException catch (e) {
      return Left(SocketFailure(message: e.message));
    } on APIException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }

  @override
  Future<void> closeConnection() async {
    await chatSocketDataSource.closeWebSocket();
  }
}
