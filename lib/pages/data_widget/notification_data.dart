import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ignore: unnecessary_import
import 'package:flutter/widgets.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/content_box_notification.dart';

import 'dart:convert';

class DataItemNotification {
  final String avatar;
  final String date;
  final String title;
  final String desc;
  final bool read;

  DataItemNotification({
    required this.avatar,
    required this.date,
    required this.title,
    required this.desc,
    required this.read,
  });

  factory DataItemNotification.fromJson(Map<String, dynamic> json) {
    return DataItemNotification(
      avatar: json['avatar'],
      date: json['date'],
      title: json['title'],
      desc: json['desc'],
      read: json['read'],
    );
  }
}

Future<List<DataItemNotification>> getData() async {
  final String response =
      await rootBundle.loadString('assets/data/notification.json');

  final List<dynamic> data = json.decode(response);

  List<DataItemNotification> dataitem =
      data.map((json) => DataItemNotification.fromJson(json)).toList();

  return dataitem;
}

// ignore: camel_case_types
class notificationData extends StatefulWidget {
  final int itemCount;

  const notificationData({super.key, this.itemCount = 1000});

  @override
  // ignore: library_private_types_in_public_api
  _notificationDataState createState() => _notificationDataState();
}

// ignore: camel_case_types
class _notificationDataState extends State<notificationData> {
  late List<DataItemNotification> _items;
  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async {
    final items = await getData();
    setState(() {
      _items = List<DataItemNotification>.from(items.take(widget.itemCount));
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<DataItemNotification>>(
      future: getData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final data = snapshot.data!;

          return ListView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: ContentBoxNoti(
                  image: item.avatar,
                  title: item.title,
                  date: item.date,
                  desc: item.desc,
                  read: item.read,
                ),
              );
            },
          );
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  getItemsFromJson() {}
}
