import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/testdrive_provider.dart';
import 'pages/splash_page.dart';
import 'pages/home_page.dart';
import 'pages/testdrive_form_page.dart';
import 'pages/testdrive_success_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TestDriveProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Test Drive App',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/home': (context) => const HomePage(),
        '/testdrive': (context) => const TestDriveFormPage(),
      },
    );
  }
}
