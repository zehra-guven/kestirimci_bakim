import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:kestirimci_bakim/pages/home_page.dart';
import 'package:kestirimci_bakim/pages/machines_page.dart';
import 'package:kestirimci_bakim/pages/maintenancePage.dart';
import 'package:kestirimci_bakim/pages/profile_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  static final GlobalKey<_MainLayoutState> navKey =
      GlobalKey<_MainLayoutState>();

  static void goToTab(int index) {
    navKey.currentState?.changeTab(index);
  }

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    MachinesPage(),
    MaintenancePage(),
    ProfilePage(),
  ];

  void changeTab(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: ConvexAppBar(
        key: MainLayout.navKey,
        style: TabStyle.react,
        backgroundColor: const Color(0xFF0099FF),
        activeColor: Colors.white,
        initialActiveIndex: _selectedIndex,
        items: const [
          TabItem(icon: Icons.dashboard, title: "Panel"),
          TabItem(icon: Icons.precision_manufacturing, title: "Makineler"),
          TabItem(icon: Icons.warning_amber_rounded, title: "Bakımlar"),
          TabItem(icon: Icons.person, title: "Profil"),
        ],
        onTap: changeTab,
      ),
    );
  }
}
