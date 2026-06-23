import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';
import 'package:whatsapp_responsive_ui/widgets/web_search_bar.dart';

class WebSearchInputBar extends StatelessWidget {
  const WebSearchInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: size.height * 0.09,
      width: size.width * 70,
      decoration: BoxDecoration(color: AppColors.appBarColor),
      child: Row(
        children: [
          Icon(Icons.emoji_emotions_outlined, color: Colors.grey),
          SizedBox(width: size.width * 0.02),
          Icon(Icons.attach_file, color: Colors.grey),
          SizedBox(width: size.width * 0.02),
          Expanded(
            child: WebSearchBar(
              text: 'Type a message',
              isShowSearchIcon: false,
            ),
          ),
          SizedBox(width: size.width * 0.02),
          Icon(Icons.mic, color: Colors.grey),
          SizedBox(width: size.width * 0.02),
        ],
      ),
    );
  }
}
