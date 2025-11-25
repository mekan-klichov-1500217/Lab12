import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const IntegrationApp());
}

class IntegrationApp extends StatelessWidget {
  const IntegrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Home Screen', key: Key('homeText'))));
  }
}