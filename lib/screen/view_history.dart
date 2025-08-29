// ignore: unused_import
// ignore_for_file: avoid_unnecessary_containers

import 'dart:convert';

import 'package:accordion/accordion.dart';
// ignore: unused_import
import 'package:accordion/controllers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:modernlogintute/components/content_box_activity.dart';

import '../components/appBarHistory.dart';

// ignore: camel_case_types
class viewHistory extends StatefulWidget {
  const viewHistory({super.key});

  @override
  _viewHistoryState createState() => _viewHistoryState();
}

// ignore: camel_case_types
class _viewHistoryState extends State<viewHistory> {
  List<Map<String, dynamic>> _data = [];

  final List<dynamic> _dataList = [];
  List<dynamic> _filteredList = [];
  // ignore: unused_field

  String? lenghtData;
  bool open = false;
  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    String jsonString =
        await rootBundle.loadString('assets/data/sign_history.json');
    List<dynamic> jsonData = json.decode(jsonString);

    // ignore: unused_local_variable
    String jsonActivity =
        await rootBundle.loadString('assets/data/activity.json');

    List<dynamic> jsonDataActivity = json.decode(jsonActivity);
    setState(() {
      _data = jsonData.cast<Map<String, dynamic>>();
      _filteredList = jsonDataActivity.cast<Map<String, dynamic>>();
      lenghtData = _data.length.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFD03131),
        appBar: const MyAppBarHistory(
          title: 'History',
        ),
        body: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(
            top: 15,
          ),
          padding: const EdgeInsets.only(
            top: 24,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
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
                    Container(
                      padding: const EdgeInsets.only(
                        top: 24,
                        left: 24,
                        right: 24,
                      ),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                      ),
                      child: Accordion(
                        paddingListTop: 0,
                        paddingListBottom: 0,
                        headerPadding: const EdgeInsets.all(0),
                        openAndCloseAnimation: false,
                        children: [
                          AccordionSection(
                            contentBackgroundColor: Colors.transparent,
                            contentBorderColor: Colors.transparent,
                            contentBorderRadius: 0,
                            contentVerticalPadding: 0,
                            headerPadding: EdgeInsets.only(
                              bottom: open == true ? 4 : 24,
                            ),
                            paddingBetweenClosedSections: 0,
                            paddingBetweenOpenSections: 0,
                            isOpen: open,
                            onOpenSection: () {
                              setState(() {
                                open = true;
                              });
                            },
                            onCloseSection: () {
                              setState(() {
                                open = false;
                              });
                            },
                            rightIcon: Container(
                              decoration: BoxDecoration(
                                color: open == true
                                    ? const Color(0xFFFFEFEF)
                                    : const Color(0xFFEAEAEA),
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(100),
                                ),
                              ),
                              child: const Icon(
                                Icons.expand_more,
                                color: Colors.black,
                              ),
                            ),
                            contentHorizontalPadding: 0,
                            contentBorderWidth: 0,
                            headerBackgroundColorOpened: Colors.transparent,
                            headerBorderRadius: 0,
                            scrollIntoViewOfItems: null,
                            headerBackgroundColor: Colors.transparent,
                            header: RichText(
                              textAlign: TextAlign.left,
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 20.0,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  height: 1,
                                ),
                                children: [
                                  const TextSpan(text: 'Signers List '),
                                  TextSpan(
                                    text: '($lenghtData)',
                                    style: const TextStyle(
                                      color: Color(0xFFD03131),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            content: SizedBox(
                              height: 200,
                              child: ListView(
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                children: List.generate(
                                  _data.length,
                                  (index) {
                                    return Container(
                                      padding: const EdgeInsets.only(
                                        top: 20,
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 40,
                                            height: 40,
                                            child: CircleAvatar(
                                              radius: 50.0,
                                              backgroundImage: AssetImage(
                                                _data[index]['avatar'],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        _data[index]['name'],
                                                        style: const TextStyle(
                                                            fontSize: 16,
                                                            color: Color(
                                                                0xFF333333),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 3,
                                                ),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        _data[index]['job'],
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            color: Color(
                                                                0xFF979797),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700),
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          if (_data[index]['status'] ==
                                              'Signed')
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 5),
                                              decoration: const BoxDecoration(
                                                  color: Color(0xFF51B879),
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(5))),
                                              child: const Text(
                                                'Signed',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          if (_data[index]['status'] ==
                                              'Waiting')
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 5),
                                              decoration: const BoxDecoration(
                                                  color: Color(0xFFE0A64E),
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(5))),
                                              child: const Text(
                                                'Waiting',
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.white),
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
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
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Activity',
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 0,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        shrinkWrap: true,
                        // physics: const NeverScrollableScrollPhysics(),
                        itemCount: _filteredList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 15),
                                child: ContentBoxActivity(
                                  image: _filteredList[index]['avatar'],
                                  date: _filteredList[index]['date'],
                                  title: _filteredList[index]['name'],
                                  status: _filteredList[index]['status'],
                                  desc: _filteredList[index]['desc'],
                                  people: _filteredList[index]['people'],
                                ),
                              )
                            ],
                          );
                        },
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
