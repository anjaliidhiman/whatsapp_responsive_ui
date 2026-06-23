import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/responsive/responsive_screen_layout.dart';
import 'package:whatsapp_responsive_ui/screens/mobile_screen_layout.dart';
import 'package:whatsapp_responsive_ui/screens/web_screen_layout.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Whatsapp UI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.backgroundColor,
      ),
      home: ResponsiveScreenLayout(
        webScreenLayout: WebScreenLayout(),
        mobileScreenLayout: MobileScreenLayout(),
      ),
    );
  }
}
