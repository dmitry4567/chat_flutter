part of 'chat_bloc.dart';

enum ChatStatus {
  initial,
  loading,
  success,
  error,
  disconnected,
}

class ChatState extends Equatable {
  final ChatStatus status;
  final List<MessageEntity>? messages;
  final ConnectionState connectionState;
  final String? errorMessage;

  const ChatState({
    required this.status,
    this.messages,
    required this.connectionState,
    this.errorMessage,
  });

  factory ChatState.initial() => const ChatState(
        status: ChatStatus.initial,
        connectionState: ConnectionState.disconnected,
        messages: null,
      );

  ChatState copyWith({
    ChatStatus? status,
    List<MessageEntity>? messages,
    ConnectionState? connectionState,
    String? errorMessage,
  }) {
    return ChatState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      connectionState: connectionState ?? this.connectionState,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        messages,
        connectionState,
        errorMessage,
      ];
}