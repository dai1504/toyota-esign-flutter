// ignore: unused_import
// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';

import '../components/appBarContent.dart';
import '../pages/data_widget/pdf_data.dart';

// ignore: camel_case_types
class viewContent extends StatefulWidget {
  const viewContent({super.key});

  @override
  _viewContentState createState() => _viewContentState();
}

// ignore: camel_case_types
class _viewContentState extends State<viewContent> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFD03131),
        appBar: const MyAppBarContent(
          title: 'Detail',
        ),
        body: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(
            top: 15,
          ),
          padding: const EdgeInsets.only(
            top: 24,
          ),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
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
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                            margin: const EdgeInsets.only(
                              bottom: 15,
                            ),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE0A64E),
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                            ),
                            child: const Text(
                              'Waiting',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            ),
                          ),
                          const Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Deloying the production plan in the first quarter of 2023',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 40,
                                height: 40,
                                child: CircleAvatar(
                                  backgroundColor: Color(0xFFFFFFFF),
                                  radius: 50.0,
                                  backgroundImage: AssetImage(
                                    'assets/images/avatar.png',
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Andrew Ainsley',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          'To:',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 12,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          maxLines: 1,
                                          softWrap: true,
                                        ),
                                        SizedBox(width: 5),
                                        Expanded(
                                          child: Text(
                                            'David Smith',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            // maxLines: 1,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                flex: 0,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      '13:20',
                                      style: TextStyle(
                                          color: Color(0xFF848484),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Text(
                                      '03/28/2023',
                                      style: TextStyle(
                                          color: Color(0xFF848484),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 24,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Dear Mr.Smith,\nCan you look through my deployment plan for manufacture for the 2023 first quarter? I`ve also included in the documents all the expense reports for the previous quarter on manufacturing',
                                  style: TextStyle(
                                    color: Color(0xFF333333),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                        child: ListView(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          child: const Column(
                            children: [
                              pdfItem(
                                dataImgType: 'assets/images/icons/pdf.svg',
                                name: 'Deployment Plan I 2023.pdf',
                                capacity: '12 MB',
                                downLink: 'assets/images/icons/pdf.svg',
                              ),
                              pdfItem(
                                dataImgType: 'assets/images/icons/pdf.svg',
                                name: 'Deployment Plan I 2023.pdf',
                                capacity: '6 MB',
                                downLink: 'assets/images/icons/pdf.svg',
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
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
