// lib/main.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/welcome_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/about_screen.dart';
import 'models/user.dart';

void main() {
  runApp(MyProfileApp());
}

class MyProfileApp extends StatefulWidget {
  const MyProfileApp({Key? key}) : super(key: key);

  static _MyProfileAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MyProfileAppState>();

  @override
  _MyProfileAppState createState() => _MyProfileAppState();
}

class _MyProfileAppState extends State<MyProfileApp> {
  ThemeMode _themeMode = ThemeMode.light;
  late Future<User> userFuture;

  @override
  void initState() {
    super.initState();
    userFuture = loadUserFromAsset();
  }

  Future<User> loadUserFromAsset() async {
    final jsonStr = await rootBundle.loadString('assets/users.json');
    final Map<String, dynamic> jsonData = json.decode(jsonStr);
    return User.fromJson(jsonData['user']);
  }

  void toggleTheme() {
    setState(() {
      _themeMode =
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final baseLight = ThemeData(
      brightness: Brightness.light,
      textTheme: GoogleFonts.interTextTheme(),
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      useMaterial3: true,
    );

    final baseDark = ThemeData(
      brightness: Brightness.dark,
      textTheme: GoogleFonts.interTextTheme(),
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal, brightness: Brightness.dark),
      useMaterial3: true,
    );

    return MaterialApp(
      title: 'My Profile App',
      theme: baseLight,
      darkTheme: baseDark,
      themeMode: _themeMode,
      initialRoute: '/',
      routes: {
        '/': (context) => FutureBuilder<User>(
          future: userFuture,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return WelcomeScreen(user: snap.data!);
          },
        ),
        '/profile': (context) => FutureBuilder<User>(
          future: userFuture,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return ProfileScreen(user: snap.data!);
          },
        ),
        '/about': (context) => FutureBuilder<User>(
          future: userFuture,
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return AboutScreen(user: snap.data!);
          },
        ),
      },
    );
  }
}
