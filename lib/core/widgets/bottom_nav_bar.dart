import 'package:flutter/material.dart';
import '../common/bottom/page_view_model.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final List<BottomNavigationItemView> items;
  final Function(int) onPageChange;
  final VoidCallback? onAddTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onPageChange,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bottom Navigation Bar
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              height: 65,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Left items
                  ...items.take(2).toList().asMap().entries.map((entry) {
                    return _buildNavItem(
                      item: entry.value,
                      index: entry.key,
                      isActive: currentIndex == entry.key,
                    );
                  }),

                  // Spacer for floating button
                  const SizedBox(width: 80),

                  // Right items
                  ...items.skip(2).toList().asMap().entries.map((entry) {
                    final actualIndex = entry.key +
                        3; // +3 because we skip 2 items and add button at index 2
                    return _buildNavItem(
                      item: entry.value,
                      index: actualIndex,
                      isActive: currentIndex == actualIndex,
                    );
                  }),
                ],
              ),
            ),
          ),
        ),

        // Floating Add Button
        if (onAddTap != null)
          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 32,
            top: -20,
            child: _buildFloatingButton(),
          ),
      ],
    );
  }

  Widget _buildNavItem({
    required BottomNavigationItemView item,
    required int index,
    required bool isActive,
  }) {
    // Determine color based on index
    Color activeColor;
    if (index == 3) {
      activeColor = Colors.orange; // Groups tab
    } else if (index == 0) {
      activeColor = const Color(0xFF9333EA); // Home tab purple
    } else {
      activeColor = const Color(0xFF6366F1); // Default indigo
    }

    final inactiveColor = Colors.grey.shade400;

    return Expanded(
      child: InkWell(
        onTap: () {
          item.changePageCallBack?.call();
          onPageChange(index);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 26,
                height: 26,
                child: isActive ? item.activeIcon : item.icon,
              ),
              const SizedBox(height: 4),
              Text(
                item.label,
                style: TextStyle(
                  color: isActive ? activeColor : inactiveColor,
                  fontSize: 11,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingButton() {
    return GestureDetector(
      onTap: onAddTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF6366F1), // Indigo
              Color(0xFF9333EA), // Purple
              Color(0xFFEC4899), // Pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.add_rounded,
          color: Colors.white,
          size: 32,
        ),
      ),
    );
  }
}
