import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';
import '../../../../core/widgets/add_menu_modal.dart';
import '../../../../core/common/bottom/page_view_model.dart';
import '../../../personal/presentation/providers/transaction_provider.dart';
import '../../../group/presentation/providers/group_provider.dart';
import '../../../personal/presentation/pages/transactions_screen.dart';
import '../../../group/presentation/pages/groups_screen.dart';
import '../../../profile/presentation/pages/profile_screen.dart';
import 'dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Define bottom navigation items
  final List<BottomNavigationItemView> _bottomNavItems = [
    BottomNavigationItemView(
      icon: Icon(Icons.home_rounded, color: Colors.grey.shade400),
      activeIcon: const Icon(Icons.home_rounded, color: Color(0xFF9333EA)),
      label: 'Trang chủ',
    ),
    BottomNavigationItemView(
      icon: Icon(Icons.receipt_long_rounded, color: Colors.grey.shade400),
      activeIcon:
          const Icon(Icons.receipt_long_rounded, color: Color(0xFF6366F1)),
      label: 'Giao dịch',
    ),
    BottomNavigationItemView(
      icon: Icon(Icons.groups_rounded, color: Colors.grey.shade400),
      activeIcon: const Icon(Icons.groups_rounded, color: Colors.orange),
      label: 'Nhóm',
    ),
    BottomNavigationItemView(
      icon: Icon(Icons.person_rounded, color: Colors.grey.shade400),
      activeIcon: const Icon(Icons.person_rounded, color: Color(0xFF6366F1)),
      label: 'Cá nhân',
    ),
  ];

  @override
  void initState() {
    super.initState();
    // Load data on startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransactionProvider>().loadTransactions();
      context.read<GroupProvider>().loadGroups();
    });
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showAddMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const AddMenuModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const DashboardScreen(), // Index 0: Trang chủ
      const TransactionsScreen(), // Index 1: Giao dịch cá nhân
      const SizedBox.shrink(), // Index 2: Placeholder (not used)
      const GroupsScreen(), // Index 3: Nhóm chia tiền
      const ProfileScreen(), // Index 4: Cá nhân
    ];

    return Scaffold(
      extendBody: true, // Allow body to extend behind bottom nav
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        items: _bottomNavItems,
        onPageChange: _onTabTapped,
        onAddTap: _showAddMenu,
      ),
    );
  }
}
