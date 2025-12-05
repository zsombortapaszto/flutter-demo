import 'package:demo_app/core/app_routes.dart';
import 'package:demo_app/repository/user_repository.dart';
import 'package:demo_app/widget/app_drawer.dart';
import 'package:flutter/material.dart';

class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final users = UserRepository.users;
    return Scaffold(
      appBar: AppBar(title: Text("Felhasználó lista")),
      drawer: AppDrawer(currentRoute: AppRoutes.list),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: [
            DataColumn(label: Text("Név")),
            DataColumn(label: Text("Email")),
            DataColumn(label: Text("Beosztás")),
          ],
          rows: users
              .map(
                (u) => DataRow(
                  cells: [
                    DataCell(Text(u.name)),
                    DataCell(Text(u.email)),
                    DataCell(Text(u.jobTitle)),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
