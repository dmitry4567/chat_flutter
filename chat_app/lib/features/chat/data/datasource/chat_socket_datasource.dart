import 'dart:async';
import 'dart:convert';
import 'package:chat_app/core/constants/app_constants.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

enum ConnectionState {
  disconnected,
  connecting,
  connected,
  reconnecting,
  error,
  manuallyClosed,
}

abstract class ChatSocketDataSource {
  Stream<ConnectionState> get connectionStateStream;
  Stream<MessageEntity> get messageStream;
  Future<void> connect();
  Future<void> sendMessage({required String message});
  Future<void> closeWebSocket();
}

class ChatSocketDataSourceImpl implements ChatSocketDataSource {
  WebSocketChannel? _channel;
  bool _isManuallyClosed = false;
  int _retryCount = 0;
  final int _maxRetries = 5;
  final Duration _baseDelay = const Duration(seconds: 2);

  final StreamController<ConnectionState> _connectionStateController;
  final StreamController<MessageEntity> _messageController;

  ChatSocketDataSourceImpl()
    : _connectionStateController =
          StreamController<ConnectionState>.broadcast(),
      _messageController = StreamController<MessageEntity>.broadcast() {
    _connectionStateController.add(ConnectionState.disconnected);
  }

  @override
  Stream<ConnectionState> get connectionStateStream =>
      _connectionStateController.stream;

  @override
  Stream<MessageEntity> get messageStream => _messageController.stream;

  @override
  Future<void> connect() async {
    if (_isManuallyClosed) {
      return;
    }

    _updateConnectionState(ConnectionState.connecting);
    _isManuallyClosed = false;

    final uri = Uri.parse(
      '${AppConstants.webosocketIp}/ws?username=${AppConstants.myUsername}',
    );

    try {
      _channel = WebSocketChannel.connect(uri);

      await _channel!.ready;

      _updateConnectionState(ConnectionState.connected);
      _retryCount = 0;

      _channel!.stream.listen(
        (data) => _handleMessage(data),
        onError: (error) => _handleError(error),
        onDone: () => _handleDone(),
        cancelOnError: true,
      );
    } catch (e) {
      _scheduleReconnect();
    }
  }

  void _handleMessage(dynamic data) {
    final Map<String, dynamic> jsonMap = json.decode(data);
    final message = MessageEntity.fromJson(jsonMap);

    _messageController.add(message);
  }

  void _handleError(dynamic error) {
    _updateConnectionState(ConnectionState.error);
    _channel = null;
    if (!_isManuallyClosed) {
      _scheduleReconnect();
    }
  }

  void _handleDone() {
    _updateConnectionState(ConnectionState.disconnected);
    _channel = null;
    if (!_isManuallyClosed) {
      _scheduleReconnect();
    }
  }

  void _scheduleReconnect() {
    if (_retryCount >= _maxRetries) {
      _updateConnectionState(ConnectionState.error);
      return;
    }

    _retryCount++;
    final delay = _baseDelay * _retryCount;
    Future.delayed(delay, () async {
      if (_isManuallyClosed) return;
      await _reconnect();
    });
  }

  Future<void> _reconnect() async {
    _updateConnectionState(ConnectionState.reconnecting);
    await connect();
  }

  void _updateConnectionState(ConnectionState state) {
    if (!_connectionStateController.isClosed) {
      _connectionStateController.add(state);
    }
  }

  @override
  Future<void> closeWebSocket() async {
    _isManuallyClosed = true;
    _updateConnectionState(ConnectionState.manuallyClosed);

    if (_channel != null) {
      await _channel!.sink.close();
      _channel = null;
    }

    if (!_connectionStateController.isClosed) {
      _connectionStateController.close();
    }
    if (!_messageController.isClosed) {
      _messageController.close();
    }
  }

  @override
  Future<void> sendMessage({required String message}) async {
    if (_channel == null) {
      await _reconnect();
    }

    try {
      _channel!.sink.add(json.encode({"text": message}));
    } catch (e) {
      _updateConnectionState(ConnectionState.error);
      _scheduleReconnect();
    }
  }

  void dispose() {
    closeWebSocket();
  }
}
