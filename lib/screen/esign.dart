// ignore: unused_import
import 'dart:io';

import 'package:flutter/material.dart';

// ignore: unnecessary_import
import 'package:flutter/widgets.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/appBar.dart';
import 'package:modernlogintute/components/bottom_menu.dart';

import 'package:modernlogintute/pages/my_document.dart';
import 'package:modernlogintute/pages/my_request.dart';
import 'package:modernlogintute/screen/creat_document.dart';

// ignore: camel_case_types
class eSign extends StatefulWidget {
  const eSign({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _eSignState createState() => _eSignState();
}

// ignore: camel_case_types
class _eSignState extends State<eSign> {
  // ignore: unused_field
  int _selectedIndex = 0;

  final PageController _pageController = PageController(initialPage: 0);

  static final List<Widget> _page = <Widget>[
    const myDocument(),
    const myRequired(),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        appBar: const MyAppBar(
          title: 'eSign',
        ),
        body: Stack(
          children: [
            PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: _page,
              onPageChanged: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
            Positioned(
              bottom: 20, // distance from the bottom of the stack
              right: 20, // distance from the right of the stack
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(100)),
                  boxShadow: [
                    BoxShadow(
                      color: Color.fromRGBO(255, 75, 75, 0.25),
                      spreadRadius: 0,
                      blurRadius: 24,
                      offset: Offset(4, 8), // changes position of shadow
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100), // border
                    ),
                    backgroundColor: const Color(0xFFD03131),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const newDocument(),
                      ),
                    );
                  },
                  child: SvgPicture.asset(
                    'assets/images/icons/18.svg',
                    width: 18,
                    height: 18,
                    fit: BoxFit.contain,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: CustomBottomNavBar(
          // onChange: (index) {},

          onChange: (index) {
            setState(() {
              _selectedIndex = index;
              _pageController.animateToPage(
                index,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            });
          },
          defaultSelectedIndex: 0,
          radius: 0,
          showLabel: true,
          textList: const [
            'Waiting for Others',
            'Action Required',
          ],
          iconList: const [
            'assets/images/icons/11.svg',
            'assets/images/icons/12.svg',
          ],
        ),
      ),
    );
  }
}
