import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';
import 'package:whatsapp_responsive_ui/widgets/users_list.dart';

class MobileScreenLayout extends StatelessWidget {
  const MobileScreenLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.appBarColor,
          title: Text('Whatsapp'),
          centerTitle: false,
          actions: [
            Icon(Icons.search),
            SizedBox(width: size.width * 0.04),
            Icon(Icons.more_vert),
            SizedBox(width: size.width * 0.04),
          ],

          bottom: TabBar(
            indicatorColor: AppColors.tabColor,
            unselectedLabelColor: Colors.grey,
            labelColor: AppColors.tabColor,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: [
              Tab(child: Text('CHAT')),
              Tab(child: Text('STATUS')),
              Tab(child: Text('CALLS')),
            ],
          ),
        ),
        body: UsersList(),
      ),
    );
  }
}
