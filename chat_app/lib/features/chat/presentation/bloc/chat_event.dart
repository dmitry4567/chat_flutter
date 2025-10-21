part of 'chat_bloc.dart';

@immutable
sealed class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class JoinChatEvent extends ChatEvent {
  const JoinChatEvent();
}

class SendMessageEvent extends ChatEvent {
  final String text;

  const SendMessageEvent({required this.text});

  @override
  List<Object?> get props => [text];
}

class GetMessagesEvent extends ChatEvent {
  const GetMessagesEvent();
}

class NewMessageEvent extends ChatEvent {
  final MessageEntity message;

  const NewMessageEvent(this.message);

  @override
  List<Object?> get props => [message];
}

class ConnectionStateChangedEvent extends ChatEvent {
  final ConnectionState connectionState;

  const ConnectionStateChangedEvent(this.connectionState);

  @override
  List<Object?> get props => [connectionState];
}

class DisconnectChatEvent extends ChatEvent {
  const DisconnectChatEvent();
}
