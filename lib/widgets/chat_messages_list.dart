import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/info.dart';
import 'package:whatsapp_responsive_ui/widgets/my_message_card.dart';
import 'package:whatsapp_responsive_ui/widgets/sender_message_card.dart';

class ChatMessagesList extends StatelessWidget {
  const ChatMessagesList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          if (messages[index]['isMe'] == true) {
            return MyMessageCard(
              message: messages[index]['text'].toString(),
              time: messages[index]['time'].toString(),
            );
          }

          return SenderMessageCard(
            message: messages[index]['text'].toString(),
            time: messages[index]['time'].toString(),
          );
        },
      ),
    );
  }
}
