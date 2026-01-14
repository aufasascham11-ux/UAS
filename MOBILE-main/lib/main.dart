import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/main_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Apotek Sehat',
      theme: ThemeData(primarySwatch: Colors.pink),
      initialRoute: '/login', // pastikan ini
      routes: {
        '/login': (context) => const LoginPage(),
        '/main': (context) => const MainPage(),
      },
    );
  }
}
