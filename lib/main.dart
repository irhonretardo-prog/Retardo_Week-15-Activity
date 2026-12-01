import 'package:flutter/material.dart';
import 'confirmation_screen.dart';
import 'form_screen.dart';

void main() => runApp(const ApexApp());

class ApexApp extends StatelessWidget {
  const ApexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APEX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1E2229),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFC8E600),
          onPrimary: Color(0xFF14171C),
          surface: Color(0xFF2A2F38),
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF14171C), letterSpacing: 0.8),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const FormScreen(),
        '/confirmation': (_) => const ConfirmationScreen(),
      },
    );
  }
}