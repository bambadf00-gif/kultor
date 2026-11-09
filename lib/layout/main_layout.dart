import 'package:flutter/material.dart';
import 'package:kultor/layout/kultor_app_bar.dart';

class MainLayout extends StatelessWidget {
  final int currenIdex;
  final Function(int) onTap;
  final Widget child;
  const MainLayout({
    super.key,
    required this.child,
    required this.currenIdex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KultorAppBar(),
      body: SafeArea(child: child),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currenIdex,
        onTap: onTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            activeIcon: Icon(Icons.video_library),
            label: 'Clips',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'My Kultor',
          ),
        ],
      ),
    );
  }
}
