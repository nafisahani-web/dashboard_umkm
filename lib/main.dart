import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const UMKMDashboardApp());
}

class UMKMDashboardApp extends StatelessWidget {
  const UMKMDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard UMKM',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xffF6F7FB),
        colorSchemeSeed: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      home: const DashboardPage(),
    );
  }
}