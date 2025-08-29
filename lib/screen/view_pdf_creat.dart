// ignore: unused_import
// ignore_for_file: avoid_unnecessary_containers

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:modernlogintute/components/appBarSignPDF.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// ignore: duplicate_import
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

const pathPDF = 'assets/pdf/Deployment Plan I 2023.pdf';

File file = File('assets/pdf/Deployment Plan I 2023.pdf');
String fileName = file.uri.pathSegments.last;

// ignore: camel_case_types
class viewPDFCreat extends StatefulWidget {
  const viewPDFCreat({super.key});

  @override
  _viewPDFCreatState createState() => _viewPDFCreatState();
}

// ignore: camel_case_types
class _viewPDFCreatState extends State<viewPDFCreat> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0.0,
          toolbarHeight: 0,
          backgroundColor: const Color(0xFFD03131),
        ),
        body: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              MyAppBarSign(
                title: fileName,
              ),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: SafeArea(
                        child: SfPdfViewer.asset(
                          file.path,
                          // canShowScrollHead: false,
                          pageSpacing: 10,
                          onDocumentLoaded: (details) {},
                          onPageChanged: (PdfPageChangedDetails details) {},
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
