import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'theme.dart';

void main() {
  runApp(const ErcAdminApp());
}

class ErcAdminApp extends StatelessWidget {
  const ErcAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ERC Admin',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const LoginScreen(), // the app always starts at the login screen
    );
  }
}
