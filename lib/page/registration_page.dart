import 'package:demo_app/core/app_routes.dart';
import 'package:demo_app/model/user.dart';
import 'package:demo_app/repository/user_repository.dart';
import 'package:demo_app/widget/app_drawer.dart';
import 'package:flutter/material.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _RegistrationPageState();
  }
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _jobTitleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Regisztráció")),
      drawer: AppDrawer(currentRoute: AppRoutes.registration),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildNameField(),
              const SizedBox(height: 24),
              _buildEmailField(),
              const SizedBox(height: 24),
              _buildJobTitleField(),
              const SizedBox(height: 24),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: "Teljes név",
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "A név megadása kötelező";
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      decoration: const InputDecoration(
        labelText: "Email cím",
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Az email megadása kötelező!";
        }
        if (!value.contains("@")) {
          return "Érvénytelen email cím!";
        }
        return null;
      },
    );
  }

  Widget _buildJobTitleField() {
    return TextFormField(
      controller: _jobTitleController,
      decoration: const InputDecoration(
        labelText: "Beosztás",
        border: OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "A beosztás megadása kötelező";
        }
        return null;
      },
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          final newUser = User(
            name: _nameController.text,
            email: _emailController.text,
            jobTitle: _jobTitleController.text,
          );

          UserRepository.users.add(newUser);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Sikeres regisztráció!")),
          );

          _nameController.clear();
          _emailController.clear();
          _jobTitleController.clear();
        }
      },
      child: const Text("Regisztráció"),
    );
  }
}
