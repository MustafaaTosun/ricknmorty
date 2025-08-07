import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Appview extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const Appview({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          indicatorColor: Theme.of(context).colorScheme.secondary,
          onDestinationSelected: navigationShell.goBranch,
          destinations: [
            NavigationDestination(
              selectedIcon: Icon(Icons.face),
              icon: Icon(Icons.face_outlined),
              label: "Karakterler",
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.bookmark),
              icon: Icon(Icons.bookmark_border),
              label: "Favoriler",
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.location_on),
              icon: Icon(Icons.location_on_outlined),
              label: "Konumlar",
            ),
            NavigationDestination(
              selectedIcon: Icon(Icons.menu),
              icon: Icon(Icons.menu_outlined),
              label: "Bölümler",
            ),
          ],
        ),
      ),
    );
  }
}

AppBar appBar(String title) {
  return AppBar(title: Text(title));
}
