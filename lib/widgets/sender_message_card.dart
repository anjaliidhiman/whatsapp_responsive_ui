import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';
import 'package:whatsapp_responsive_ui/utils/info.dart';

class SenderMessageCard extends StatelessWidget {
  final String message;
  final String time;
  const SenderMessageCard({
    super.key,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Align(
      alignment: Alignment.centerLeft,
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        elevation: 5,
        child: Container(
          padding: EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 5),
          decoration: BoxDecoration(
            color: AppColors.senderMessageColor,
            borderRadius: BorderRadius.circular(8),
          ),
          constraints: BoxConstraints(maxWidth: size.width * 0.55),
          child: Column(
            children: [
              Text(message),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(time),
                  SizedBox(width: 8),
                  Icon(Icons.done_all),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
