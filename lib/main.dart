// ignore: unnecessary_import
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:modernlogintute/screen/check_code.dart';
import 'package:modernlogintute/screen/loading.dart';
import 'package:modernlogintute/screen/search_page.dart';

import 'package:modernlogintute/screen/view_history.dart';
import 'package:modernlogintute/screen/view_pdf.dart';
import 'package:modernlogintute/screen/view_pdf_creat.dart';
import 'package:modernlogintute/screen/view_pdf_required.dart';
import 'package:modernlogintute/screen/view_share.dart';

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
      initialRoute: '/viewpdfcreat',
      routes: {
        '/': (context) => const LoginPage(),
        '/loading': (context) => const loadingScreen(),
        '/dashboard': (context) => const UserDashboard(),
        '/esign': (context) => const eSign(),
        '/search': (context) => const FullScreenSearchBarWithData(),
        '/viewcontent': (context) => const viewContent(),
        '/viewpdf': (context) => const viewPDF(),
        '/viewpdfrequired': (context) => const viewPDFRequired(),
        '/viewpdfcreat': (context) => const viewPDFCreat(),
        '/history': (context) => const viewHistory(),
        '/share': (context) => const viewShare(),
        '/newdocument': (context) => const newDocument(),
        '/checkcode': (context) => const CheckCode(
              phoneNumber: '',
            )
      },
    );
  }
}
