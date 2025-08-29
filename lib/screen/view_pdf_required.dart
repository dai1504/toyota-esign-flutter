import 'dart:io';
import 'package:flutter/material.dart';
import 'package:modernlogintute/components/appBarPDFRequired.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

const pathPDF = 'assets/pdf/Deployment Plan I 2023.pdf';

File file = File('assets/pdf/Deployment Plan I 2023.pdf');
String fileName = file.uri.pathSegments.last;

// ignore: camel_case_types
class viewPDFRequired extends StatefulWidget {
  const viewPDFRequired({super.key});

  @override
  _viewPDFRequiredState createState() => _viewPDFRequiredState();
}

// ignore: camel_case_types
class _viewPDFRequiredState extends State<viewPDFRequired> {
  String pageNumber = '';
  String pageCount = '';
  String pageNumberString = '';

  final PdfViewerController _pdfViewerController = PdfViewerController();

  @override
  void initState() {
    super.initState();

    setState(() {
      pageNumberString = pageNumber.toString();
    });
  }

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
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  const MyAppBarPDFRequired(),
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
                              // canShowScrollHead: false,
                              pageSpacing: 10,
                              controller: _pdfViewerController,
                              onDocumentLoaded: (details) {
                                pageCount =
                                    details.document.pages.count.toString();
                              },
                              onPageChanged: (PdfPageChangedDetails details) {
                                setState(() {
                                  pageNumber = details.newPageNumber.toString();
                                });
                                print(pageNumber);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Positioned(
              //   bottom: 40,
              //   right: 0,
              //   child: Container(
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 25,
              //       vertical: 20,
              //     ),
              //     decoration: const BoxDecoration(
              //       color: Color.fromRGBO(24, 26, 32, 0.6),
              //       borderRadius: BorderRadius.only(
              //         topLeft: Radius.circular(50),
              //         bottomLeft: Radius.circular(50),
              //       ),
              //     ),
              //     child: Row(
              //       children: [
              //         const Text(
              //           'Page',
              //           style: TextStyle(
              //               color: Colors.white,
              //               fontSize: 14,
              //               fontWeight: FontWeight.w500),
              //         ),
              //         const SizedBox(
              //           width: 5,
              //         ),
              //         Text(
              //           pageNumber ?? '1',
              //           style: const TextStyle(
              //             color: Colors.white,
              //             fontSize: 14,
              //             fontWeight: FontWeight.w500,
              //           ),
              //         ),
              //         const SizedBox(
              //           width: 5,
              //         ),
              //         const Text(
              //           'of',
              //           style: TextStyle(
              //             color: Colors.white,
              //             fontSize: 14,
              //             fontWeight: FontWeight.w500,
              //           ),
              //         ),
              //         const SizedBox(
              //           width: 5,
              //         ),
              //         Text(
              //           pageCount ?? '1',
              //           style: const TextStyle(
              //             color: Colors.white,
              //             fontSize: 14,
              //             fontWeight: FontWeight.w500,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
