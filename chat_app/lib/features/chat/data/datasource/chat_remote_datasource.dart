import 'package:chat_app/core/api/api_client.dart';
import 'package:chat_app/core/constants/app_constants.dart';
import 'package:chat_app/core/failures/exceptions.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:dio/dio.dart';

abstract class ChatRemoteDataSource {
  Future<List<MessageEntity>> getChatMessages();
}

class ChatRemoteDatasourceImpl implements ChatRemoteDataSource {
  const ChatRemoteDatasourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<List<MessageEntity>> getChatMessages() async {
    try {
      final response = await apiClient.get(
        '${AppConstants.baseIp}/messages',
        options: Options(),
      );

      if (response.statusCode != 200) {
        throw APIException(
          message: response.data,
          statusCode: response.statusCode!,
        );
      }

      return (response.data as List)
          .map((m) => MessageEntity.fromJson(m))
          .toList();
    } on DioException catch (e) {
      throw convertDioErrorToFailure(e);
    }
  }
}
