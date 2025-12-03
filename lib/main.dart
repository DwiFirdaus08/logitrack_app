import 'package:flutter/material.dart';
import 'ui/login_page.dart';

void main() {
  runApp(const LogiTrackApp());
}

class LogiTrackApp extends StatelessWidget {
  const LogiTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LogiTrack',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // Set halaman awal ke Login Page
      home: const LoginPage(),
    );
  }
}
