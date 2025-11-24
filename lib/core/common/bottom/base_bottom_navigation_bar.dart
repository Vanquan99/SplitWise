import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:split_wise/core/constants/color_constants.dart';

import 'page_view_model.dart';

class BaseBottomNavigationBar extends StatelessWidget {
  const BaseBottomNavigationBar({
    required this.currentIndex,
    required this.items,
    super.key,
    this.onPageChange,
  });

  final int currentIndex;
  final List<BottomNavigationItemView> items;
  final void Function(int)? onPageChange;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      items: items.mapIndexed((index, element) {
        return _customNavBarItem(
          item: element,
          onTap: () {
            items[index].changePageCallBack?.call();
            onPageChange?.call(index);
          },
        );
      }).toList(),
      backgroundColor: AppColors.primary,
      type: BottomNavigationBarType.fixed,
      selectedFontSize: 0,
      unselectedFontSize: 0,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      elevation: 0,
    );
  }

  BottomNavigationBarItem _customNavBarItem({
    required BottomNavigationItemView item,
    required void Function() onTap,
  }) {
    return BottomNavigationBarItem(
      label: '',
      icon: _buildIcon(
        onTap: onTap,
        icon: item.icon,
        title: item.label,
      ),
      activeIcon: _buildIcon(
        onTap: onTap,
        icon: item.activeIcon,
        title: item.label,
        isActiveIcon: true,
      ),
    );
  }

  Widget _buildIcon({
    required VoidCallback onTap,
    required Widget icon,
    required String title,
    bool isActiveIcon = false,
  }) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        decoration: const BoxDecoration(shape: BoxShape.circle),
        padding: const EdgeInsets.all(8),
        width: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 35,
              height: 35,
              child: icon,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: isActiveIcon ? Colors.amberAccent : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
