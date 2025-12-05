import 'package:demo_app/core/app_routes.dart';
import 'package:demo_app/page/registration_page.dart';
import 'package:demo_app/page/user_list_stateful_page.dart';
import 'package:flutter/material.dart';

import '../page/user_list_page.dart';

class AppDrawer extends StatelessWidget {
  final String currentRoute;

  const AppDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person_add),
            title: const Text("Regisztráció"),
            selected: currentRoute == AppRoutes.registration,
            selectedTileColor: Colors.blue.shade100,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const RegistrationPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.table_chart),
            title: const Text("Felhasználók listája"),
            selected: currentRoute == AppRoutes.list,
            selectedTileColor: Colors.blue.shade100,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const UserListPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.table_chart),
            title: const Text("Felhasználók dinamikus listája"),
            selected: currentRoute == AppRoutes.listExternal,
            selectedTileColor: Colors.blue.shade100,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const UserListStatefulPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
