import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {

  final Widget ? leading;
  final Widget? trailing;
  final Widget ? subTitle;
  final Widget ? title;
  const CustomAppBar({super.key,this.trailing,this.subTitle,this.leading,this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      trailing: trailing,
      subtitle: subTitle,
      title: title,
    );
  }
}
