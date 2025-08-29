// ignore: unnecessary_import
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:modernlogintute/screen/login_page.dart';

// ignore: camel_case_types
class loadingScreen extends StatefulWidget {
  const loadingScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _loadingScreenState createState() => _loadingScreenState();
}

// ignore: camel_case_types
class _loadingScreenState extends State<loadingScreen> {
  @override
  Widget build(BuildContext context) {
    Timer(
        Duration(seconds: 2),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (BuildContext context) => const LoginPage())));
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            top: 20,
            child: SizedBox(
              width: 1,
              height: 1000,
              child: Container(
                width: 1,
                height: double.maxFinite,
                color: const Color(0xFF333333).withOpacity(0.1),
              ),
            ),
          ),
          Container(
            width: double.maxFinite,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(
                            height: 120,
                          ),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned(
                                child: SizedBox(
                                  width: 1000,
                                  height: 1,
                                  child: Container(
                                    width: 1,
                                    height: double.maxFinite,
                                    color: const Color(0xFF333333)
                                        .withOpacity(0.1),
                                  ),
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                  left: 60,
                                  right: 60,
                                ),
                                padding: const EdgeInsets.all(65),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: const Color(0xFF333333)
                                        .withOpacity(0.15),
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(200),
                                  ),
                                ),
                                child: Image.asset(
                                  'assets/images/logo-loading.png',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          Column(
                            children: [
                              Image.asset(
                                'assets/images/logo.png',
                                fit: BoxFit.contain,
                                width: 230,
                                height: 50,
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                constraints: const BoxConstraints(
                                  maxWidth: 195,
                                ),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: const TextSpan(
                                    style: TextStyle(
                                      fontSize: 16.0,
                                      color: Colors.black,
                                      height: 1.5,
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(
                                          text:
                                              'Start managing all your documents '),
                                      TextSpan(
                                        text: 'with eSign!',
                                        style: TextStyle(
                                          color: Colors.red,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 50,
                              ),
                              const SizedBox(
                                width: 100,
                                child: LoadingIndicator(
                                  indicatorType: Indicator.ballSpinFadeLoader,
                                  colors: [Color(0xFFD03131)],
                                  strokeWidth: 1,
                                ),
                              ),
                              const SizedBox(
                                height: 200,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              padding: const EdgeInsets.only(
                top: 20,
              ),
              child: Image.asset(
                "assets/images/shadow.png",
                height: 150,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.fitWidth,
                alignment: AlignmentDirectional.topStart,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: Container(
              padding: const EdgeInsets.only(
                bottom: 20,
              ),
              child: Image.asset(
                "assets/images/shadow2.png",
                height: 190,
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
                alignment: AlignmentDirectional.topCenter,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
