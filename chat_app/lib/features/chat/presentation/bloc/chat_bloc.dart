import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/domain/entity/message.dart';
import 'package:chat_app/features/chat/domain/usecases/connect_chat.dart';
import 'package:chat_app/features/chat/domain/usecases/get_messages.dart';
import 'package:chat_app/features/chat/domain/usecases/listen_connection.dart';
import 'package:chat_app/features/chat/domain/usecases/listen_message.dart';
import 'package:chat_app/features/chat/domain/usecases/send_message.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ConnectChat connectChat;
  final SendMessage sendMessage;
  final GetMessages getMessages;
  final ListenToConnectionState listenToConnectionState;
  final ListenToMessages listenToMessages;

  StreamSubscription<ConnectionState>? _connectionSubscription;
  StreamSubscription<MessageEntity>? _messageSubscription;

  ChatBloc({
    required this.connectChat,
    required this.sendMessage,
    required this.getMessages,
    required this.listenToConnectionState,
    required this.listenToMessages,
  }) : super(ChatState.initial()) {
    on<JoinChatEvent>(_onJoinChat);
    on<SendMessageEvent>(_onSendMessage);
    on<GetMessagesEvent>(_onGetMessages);
    on<ConnectionStateChangedEvent>(_onConnectionStateChanged);
    on<NewMessageEvent>(_onNewMessage);
    on<DisconnectChatEvent>(_onDisconnect);
  }

  @override
  Future<void> close() {
    _connectionSubscription?.cancel();
    _messageSubscription?.cancel();
    return super.close();
  }

  Future<void> _onJoinChat(JoinChatEvent event, Emitter<ChatState> emit) async {
    emit(state.copyWith(status: ChatStatus.loading));

    add(GetMessagesEvent());

    _connectionSubscription?.cancel();
    _connectionSubscription = listenToConnectionState().listen(
      (connectionState) {
        add(ConnectionStateChangedEvent(connectionState));
      },
      onError: (error) {
        emit(
          state.copyWith(
            status: ChatStatus.error,
            errorMessage: 'Connection error: $error',
          ),
        );
      },
    );

    _messageSubscription?.cancel();
    _messageSubscription = listenToMessages().listen(
      (message) {
        add(NewMessageEvent(message));
      },
      onError: (error) {
        emit(
          state.copyWith(
            status: ChatStatus.error,
            errorMessage: 'Message stream error: $error',
          ),
        );
      },
    );

    final result = await connectChat();
    result.fold(
      (failure) => emit(
        state.copyWith(status: ChatStatus.error, errorMessage: failure.message),
      ),
      (_) {},
    );
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    if (state.connectionState != ConnectionState.connected) {
      emit(
        state.copyWith(
          status: ChatStatus.error,
          errorMessage: 'Cannot send message: Not connected',
        ),
      );
      return;
    }

    final result = await sendMessage(SendMessageParams(message: event.text));

    result.fold(
      (error) => emit(
        state.copyWith(status: ChatStatus.error, errorMessage: error.message),
      ),
      (_) {},
    );
  }

  Future<void> _onGetMessages(
    GetMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(status: ChatStatus.loading));

    final result = await getMessages();

    result.fold(
      (error) => emit(
        state.copyWith(status: ChatStatus.error, errorMessage: error.message),
      ),
      (messages) => emit(
        state.copyWith(
          status: ChatStatus.success,
          messages: messages.reversed.toList(),
        ),
      ),
    );
  }

  void _onConnectionStateChanged(
    ConnectionStateChangedEvent event,
    Emitter<ChatState> emit,
  ) {
    final newStatus = _mapConnectionStateToChatStatus(event.connectionState);

    emit(
      state.copyWith(connectionState: event.connectionState, status: newStatus),
    );

    if (event.connectionState == ConnectionState.connected) {
      add(GetMessagesEvent());
    }
  }

  void _onNewMessage(NewMessageEvent event, Emitter<ChatState> emit) {
    final currentMessages = state.messages ?? [];
    final messageExists = currentMessages.any(
      (msg) => msg.id == event.message.id,
    );

    if (!messageExists) {
      emit(state.copyWith(messages: [event.message, ...currentMessages]));
    }
  }

  Future<void> _onDisconnect(
    DisconnectChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    _connectionSubscription?.cancel();
    _messageSubscription?.cancel();

    emit(ChatState.initial());
  }

  ChatStatus _mapConnectionStateToChatStatus(ConnectionState connectionState) {
    switch (connectionState) {
      case ConnectionState.connected:
        return ChatStatus.success;
      case ConnectionState.connecting:
      case ConnectionState.reconnecting:
        return ChatStatus.loading;
      case ConnectionState.disconnected:
      case ConnectionState.manuallyClosed:
        return ChatStatus.disconnected;
      case ConnectionState.error:
        return ChatStatus.error;
    }
  }
}
