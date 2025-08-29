// ignore: unused_import
// ignore_for_file: avoid_unnecessary_containers

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:modernlogintute/components/appBarPDF.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

const pathPDF = 'assets/pdf/Deployment Plan I 2023.pdf';

File file = File('assets/pdf/Deployment Plan I 2023.pdf');
String fileName = file.uri.pathSegments.last;

// ignore: camel_case_types
class viewPDF extends StatefulWidget {
  const viewPDF({super.key});

  @override
  _viewPDFState createState() => _viewPDFState();
}

// ignore: camel_case_types
class _viewPDFState extends State<viewPDF> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFD03131),
        appBar: AppBar(
          elevation: 0.0,
          toolbarHeight: 0,
          backgroundColor: const Color(0xFFD03131),
        ),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              const MyAppBarPDF(),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      width: double.maxFinite,
                      padding: const EdgeInsets.only(
                        left: 24,
                        right: 24,
                        bottom: 24,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              fileName,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Expanded(
                      child: SafeArea(
                        child: SfPdfViewer.asset(
                          file.path,
                          pageSpacing: 10,
                          onPageChanged: (PdfPageChangedDetails details) {
                            print(details.newPageNumber);
                            print(details.isFirstPage);
                          },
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
