import 'package:flutter/material.dart';
import 'package:modernlogintute/screen/file.dart';
import 'package:modernlogintute/screen/loading.dart';

import 'screen/dashboard.dart';
import 'screen/esign.dart';
import 'screen/view_content.dart';
// ignore: unused_import
import 'screen/creat_document.dart';
import 'screen/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Inter',
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/esign',
      routes: {
        '/': (context) => const LoginPage(),
        '/loading': (context) => const loadingScreen(),
        '/dashboard': (context) => const UserDashboard(),
        '/esign': (context) => const eSign(),
        '/viewcontent': (context) => const viewContent(),
        '/newdocument': (context) => const newDocument(),
      },
    );
  }
}
