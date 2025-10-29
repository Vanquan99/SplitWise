import 'package:flutter/material.dart';
import 'app_routes.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/personal/presentation/pages/add_transaction_page.dart';
import '../../features/group/presentation/pages/add_group_page.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.addTransaction:
        return MaterialPageRoute(builder: (_) => const AddTransactionPage());

      case AppRoutes.addGroup:
        return MaterialPageRoute(builder: (_) => const AddGroupPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
