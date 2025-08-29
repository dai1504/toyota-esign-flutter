// ignore: unused_import
import 'dart:io';

import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// ignore: unnecessary_import
import 'package:flutter/widgets.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/icon_button.dart';
import 'package:modernlogintute/components/menu_pop.dart';
import 'package:modernlogintute/components/notification.dart';
import 'package:modernlogintute/components/title_view_all.dart';

import 'package:modernlogintute/pages/data_widget/data_dashboard.dart';
import 'package:modernlogintute/pages/data_widget/notification_data.dart';
import 'package:modernlogintute/screen/esign.dart';

class UserDashboard extends StatefulWidget {
  const UserDashboard({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _UserDashboardState createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        appBar: AppBar(
          backgroundColor: const Color(0xFFD03131),
          toolbarHeight: 10,
          bottomOpacity: 0.0,
          elevation: 0.0,
        ),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    width: MediaQuery.of(context).size.width,
                    height: 210,
                    child: Container(
                      height: 1000,
                      width: double.maxFinite,
                      decoration: const BoxDecoration(
                          color: Color(0xFFD03131),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                            bottomRight: Radius.circular(20),
                          )),
                    ),
                  ),
                  Column(
                    children: [
                      Container(
                        width: double.maxFinite,
                        height: 100,
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(0)),
                            color: Color(0xFFD03131)),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(50)),
                                          border: Border.all(
                                            width: 3,
                                            color: Colors.white,
                                          ),
                                        ),
                                        width: 67,
                                        height: 67,
                                        child: const CircleAvatar(
                                          radius: 50.0,
                                          backgroundImage: AssetImage(
                                            'assets/images/avatar.png',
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
                                              children: const [
                                                Expanded(
                                                  child: Text(
                                                    'Andrew Ainsley',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: const [
                                                Expanded(
                                                  child: Text(
                                                    'Admin',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16,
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
                                ),
                                Flexible(
                                  fit: FlexFit.loose,
                                  flex: 0,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: const [
                                      NotificationIcon(
                                        iconData:
                                            'assets/images/icons/noti.svg',
                                        notificationCount: 1,
                                      ),
                                      PopupMenu(),
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 15),
                        padding:
                            const EdgeInsets.fromLTRB(15.0, 15.0, 15.0, 5.0),
                        decoration: const BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Color.fromRGBO(51, 51, 51, 0.08),
                                spreadRadius: 5,
                                blurRadius: 25,
                                offset:
                                    Offset(5, 5), // changes position of shadow
                              ),
                            ],
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Color(0xFFFFFFFF)),
                        child: Column(
                          children: [
                            Wrap(
                              spacing: 22,
                              children: [
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/1.svg',
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const eSign(),
                                      ),
                                    );
                                  },
                                  isActive: false,
                                  text: 'eSign',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/2.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Scan Code',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/3.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Watermark',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/4.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Split PDF',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/5.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Merge',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/6.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Secure',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/7.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'Compress',
                                ),
                                CustomIconButton(
                                  iconPath: 'assets/images/icons/8.svg',
                                  onPressed: () {},
                                  isActive: false,
                                  text: 'All Tools',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Expanded(
                flex: 2,
                child: ListView(
                  children: [
                    Container(
                      margin:
                          const EdgeInsets.only(top: 20, left: 15, right: 15),
                      child: Column(
                        children: [
                          const TitleViewAll(
                            title: 'eSign Tracking',
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: const [
                              Expanded(
                                child: trackingData(
                                  icon: 'assets/images/icons/d-1.svg',
                                  title: 'Waiting\nfor Other',
                                  jsonFile: 'assets/data/waiting.json',
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: trackingData(
                                  icon: 'assets/images/icons/d-2.svg',
                                  title: 'Action\nRequired',
                                  jsonFile: 'assets/data/request.json',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Container(
                      margin:
                          const EdgeInsets.only(top: 20, left: 15, right: 15),
                      child: Column(
                        children: const [
                          TitleViewAll(
                            title: 'Notification',
                            linkText: 'View All',
                          ),
                          SizedBox(height: 20),
                          notificationData(
                            itemCount: 2,
                          ),
                        ],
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
