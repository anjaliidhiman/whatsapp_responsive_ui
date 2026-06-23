import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';
import 'package:whatsapp_responsive_ui/utils/info.dart';

class UsersList extends StatelessWidget {
  const UsersList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) =>
          Divider(color: AppColors.dividerColor, indent: 10, endIndent: 10),
      itemCount: info.length,
      itemBuilder: (context, index) {
        final user = info[index];
        return Padding(
          padding: const EdgeInsets.only(top: 15),
          child: GestureDetector(
            onTap: () {},
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(user['profilePic'].toString()),
                radius: 40,
              ),

              title: Text(
                user['name'].toString(),
                style: TextStyle(fontSize: 18),
              ),

              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  user['message'].toString(),
                  style: TextStyle(fontSize: 15),
                ),
              ),
              trailing: Text(
                user['time'].toString(),
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
          ),
        );
      },
    );
  }
}
