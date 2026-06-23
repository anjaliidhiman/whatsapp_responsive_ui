import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';

class WebChatAppBar extends StatelessWidget {
  const WebChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: size.height * 0.09,
      width: size.width * 70,
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: AppColors.appBarColor),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://upload.wikimedia.org/wikipedia/commons/8/85/Elon_Musk_Royal_Society_%28crop1%29.jpg',
                ),
                radius: 22,
              ),

              SizedBox(width: size.width * 0.02),
              Text('Pihu Dhiman', style: TextStyle(fontSize: 17)),
            ],
          ),

          Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: size.width * 0.01),
              Icon(Icons.more_vert, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }
}
