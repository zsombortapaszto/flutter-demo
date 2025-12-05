import 'package:demo_app/core/app_routes.dart';
import 'package:demo_app/service/api_service.dart';
import 'package:demo_app/widget/app_drawer.dart';
import 'package:flutter/material.dart';

class UserListStatefulPage extends StatefulWidget {
  const UserListStatefulPage({super.key});

  @override
  State<StatefulWidget> createState() => _UserListStatefulPage();
}

class _UserListStatefulPage extends State<UserListStatefulPage> {
  List<dynamic> externalUsers = [];

  @override
  Widget build(BuildContext context) {
    final users = ApiService.fetchExternalUsers();
    return Scaffold(
      appBar: AppBar(title: Text("Felhasználó lista")),
      drawer: AppDrawer(currentRoute: AppRoutes.listExternal),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: [
            DataColumn(label: Text("Név")),
            DataColumn(label: Text("Email")),
            DataColumn(label: Text("Beosztás")),
          ],
          rows: externalUsers
              .map(
                (u) => DataRow(
                  cells: [
                    DataCell(Text(u["name"])),
                    DataCell(Text(u["email"] ?? "—")),
                    DataCell(Text(u["company"]?["name"] ?? "—")),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    loadExternalUsers();
  }

  Future<void> loadExternalUsers() async {
    try {
      final data = await ApiService.fetchExternalUsers();
      setState(() {
        externalUsers = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Hiba történt: $e")));
    } finally {}
  }
}
