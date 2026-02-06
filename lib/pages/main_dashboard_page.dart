import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import 'dashboard_content.dart';

class MainDashboardPage extends StatefulWidget {
  const MainDashboardPage({super.key});

  @override
  State<MainDashboardPage> createState() => _MainDashboardPageState();
}

class _MainDashboardPageState extends State<MainDashboardPage> {
  String selectedMenu = 'dashboard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selected: selectedMenu,
            onSelect: (menu) {
              setState(() {
                selectedMenu = menu;
              });
            },
          ),
          Expanded(
            child: DashboardContent(
              selectedMenu: selectedMenu,
            ),
          ),
        ],
      ),
    );
  }
}
