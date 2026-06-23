import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/widgets/chat_messages_list.dart';

import 'package:whatsapp_responsive_ui/widgets/users_list.dart';
import 'package:whatsapp_responsive_ui/widgets/web_chat_app_bar.dart';
import 'package:whatsapp_responsive_ui/widgets/web_profile_bar.dart';
import 'package:whatsapp_responsive_ui/widgets/web_search_bar.dart';
import 'package:whatsapp_responsive_ui/widgets/web_search_input.dart';

class WebScreenLayout extends StatelessWidget {
  const WebScreenLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                WebProfileBar(),
                WebSearchBar(text: 'Search or start new chat'),
                SizedBox(width: 370, child: UsersList()),
              ],
            ),
          ),

          Expanded(
            child: Container(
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
          ),
        ],
      ),
    );
  }
}
