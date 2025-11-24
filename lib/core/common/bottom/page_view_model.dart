import 'package:flutter/material.dart';

class BottomNavigationItemView {
  const BottomNavigationItemView({
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.changePageCallBack,
  });

  final Widget icon;
  final Widget activeIcon;
  final String label;
  final void Function()? changePageCallBack;
}
