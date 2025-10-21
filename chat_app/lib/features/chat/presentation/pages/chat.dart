import 'package:auto_route/auto_route.dart';
import 'package:chat_app/core/constants/app_constants.dart';
import 'package:chat_app/core/theme/font.dart';
import 'package:chat_app/features/chat/data/datasource/chat_socket_datasource.dart';
import 'package:chat_app/features/chat/presentation/bloc/chat_bloc.dart';
import 'package:chat_app/features/chat/presentation/widgets/message_widget.dart';
import 'package:flutter/material.dart' hide ConnectionState;
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<ChatBloc>().add(JoinChatEvent());
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2F3F8),
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, 44),
        child: SafeArea(
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "User",
                  style: AppTextStyle.titleH4.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                BlocBuilder<ChatBloc, ChatState>(
                  buildWhen: (previous, current) =>
                      previous.connectionState != current.connectionState,
                  builder: (context, state) {
                    switch (state.connectionState) {
                      case ConnectionState.disconnected:
                        return Text(
                          "Отключен",
                          style: AppTextStyle.labelXs.copyWith(
                            color: Colors.grey,
                          ),
                        );
                      case ConnectionState.connecting:
                      case ConnectionState.reconnecting:
                        return Text(
                          "Подключение",
                          style: AppTextStyle.labelXs.copyWith(
                            color: Colors.orangeAccent,
                          ),
                        );
                      case ConnectionState.connected:
                        return Text(
                          "Подключено",
                          style: AppTextStyle.labelXs.copyWith(
                            color: Colors.green,
                          ),
                        );
                      case ConnectionState.error:
                      case ConnectionState.manuallyClosed:
                        return Text(
                          "Ошибка подключения",
                          style: AppTextStyle.labelXs.copyWith(
                            color: Colors.red,
                          ),
                        );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  if (state.messages != null) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.messages!.length,
                      controller: _controller,
                      reverse: true,
                      itemBuilder: (context, index) {
                        final message = state.messages![index];
                        final isMe =
                            message.username == AppConstants.myUsername;

                        return MessageWidget(isMe: isMe, message: message);
                      },
                    );
                  }
                  return Container();
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  return Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: 'Сообщение',
                            border: const OutlineInputBorder(),
                            contentPadding: const EdgeInsets.symmetric(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () {
                          if (_messageController.text.isNotEmpty) {
                            context.read<ChatBloc>().add(
                              SendMessageEvent(
                                text: _messageController.text.trim(),
                              ),
                            );
                            _messageController.text = '';
                          }
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
