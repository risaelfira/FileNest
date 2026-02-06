import 'package:flutter/material.dart';

class DashboardContent extends StatelessWidget {
  final String selectedMenu;

  const DashboardContent({
    super.key,
    required this.selectedMenu,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        selectedMenu.toUpperCase(),
        style: const TextStyle(fontSize: 24),
      ),
    );
  }
}
