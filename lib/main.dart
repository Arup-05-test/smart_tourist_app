import 'package:flutter/material.dart';
import 'pages/splash_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';
import 'pages/sos_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(SmartTouristApp());
}

class SmartTouristApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Tourist Safety',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => SplashPage(),
        '/register': (context) => RegisterPage(),
        '/home': (context) => HomePage(),
        '/sos': (context) => SosPage(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
