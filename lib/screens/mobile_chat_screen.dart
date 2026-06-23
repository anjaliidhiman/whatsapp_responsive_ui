import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/widgets/chat_messages_list.dart';
import 'package:whatsapp_responsive_ui/widgets/web_chat_app_bar.dart';
import 'package:whatsapp_responsive_ui/widgets/web_search_input.dart';

class MobileChatScreen extends StatelessWidget {
  const MobileChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/images/backgroundImage.png'),
          ),
        ),

        child: Column(
          children: [
            WebChatAppBar(),
            Expanded(child: ChatMessagesList()),
            WebSearchInputBar(),
          ],
        ),
      ),
    );
  }
}
