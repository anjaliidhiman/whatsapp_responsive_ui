import 'package:flutter/material.dart';
import 'package:whatsapp_responsive_ui/utils/colors.dart';

class WebSearchBar extends StatelessWidget {
  final String text;
  final bool isShowSearchIcon;
  const WebSearchBar({
    super.key,
    required this.text,
    this.isShowSearchIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.dividerColor, width: 1),
        ),
      ),
      height: size.height * 0.09,
      width: 370,
      child: TextFormField(
        decoration: InputDecoration(
          hintText: text,
          hintStyle: TextStyle(fontSize: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
          fillColor: AppColors.searchBarColor,
          filled: true,
          prefixIcon: isShowSearchIcon ? Icon(Icons.search, size: 20) : null,
        ),
      ),
    );
  }
}
