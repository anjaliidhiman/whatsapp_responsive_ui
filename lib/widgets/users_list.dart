import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/screens/mobile_chat_screen.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';
import 'package:whatsapp_responsive_ui/utils/info.dart';

class UsersList extends StatelessWidget {
  const UsersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (context, index) =>
          Divider(color: AppColors.dividerColor),
      itemCount: info.length,
      itemBuilder: (context, index) {
        final user = info[index];
        return Padding(
          padding: const EdgeInsets.only(top: 15),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MobileChatScreen()),
              );
            },
            leading: CircleAvatar(
              backgroundImage: NetworkImage(user['profilePic'].toString()),
              radius: 30,
            ),

            title: Text(
              user['name'].toString(),
              style: TextStyle(fontSize: 16),
            ),

            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4.0, bottom: 5),
              child: Text(
                user['message'].toString(),
                style: TextStyle(fontSize: 14),
              ),
            ),
            trailing: Text(
              user['time'].toString(),
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        );
      },
    );
  }
}
