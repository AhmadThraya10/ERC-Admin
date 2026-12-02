import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme.dart';
import '../widgets/erc_logo.dart';
import '../widgets/status_badge.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;
  String? errorMessage;

  void login() {
    final username = usernameController.text;
    final password = passwordController.text;

    if (AppData.checkLogin(username, password)) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
      );
    } else if (username.isEmpty || password.isEmpty) {
      setState(() => errorMessage = 'Please enter your username and password.');
    } else {
      setState(() => errorMessage = 'Wrong username or password.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const ErcLogo(size: 130),
              const SizedBox(height: 16),
              const Text(
                'ERC Admin',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Wrap(
                spacing: 8,
                children: [
                  StatusBadge(label: '400 members', color: AppColors.red),
                  StatusBadge(label: '46 vehicles', color: AppColors.red),
                ],
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.visibility_outlined),
                            onPressed: () =>
                                setState(() => hidePassword = !hidePassword),
                          ),
                        ),
                      ),
                      if (errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Text(
                            errorMessage!,
                            style: const TextStyle(color: AppColors.red),
                          ),
                        ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: login,
                        child: const Text('Log in'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Demo account: admin / erc2026'),
            ],
          ),
        ),
      ),
    );
  }
}
