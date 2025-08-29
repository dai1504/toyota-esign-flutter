import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: camel_case_types
class trackingData extends StatefulWidget {
  final String title;
  final String icon;
  final String jsonFile;

  // ignore: prefer_const_constructors_in_immutables

  const trackingData({
    super.key,
    required this.title,
    required this.icon,
    required this.jsonFile,
  });
  @override
  // ignore: library_private_types_in_public_api
  _trackingDataState createState() => _trackingDataState();
}

// ignore: camel_case_types
class _trackingDataState extends State<trackingData> {
  // List<dynamic> _dataList = [];
  int number = 0;
  String dataNumber = '';
  Future<String> loadJson() async {
    return await rootBundle.loadString(widget.jsonFile);
  }

  @override
  void initState() {
    super.initState();
    main();
  }

  void main() async {
    String jsonString = await loadJson();
    List<dynamic> jsonList = jsonDecode(jsonString);
    number = jsonList.length;
    setState(() {
      dataNumber = number.toString();
      print(dataNumber);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(51, 51, 51, 0.08),
            spreadRadius: 5,
            blurRadius: 25,
            offset: Offset(5, 5), // changes position of shadow
          ),
        ],
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF333333),
                ),
              ),
              SvgPicture.asset(
                widget.icon,
                width: 24,
                height: 24,
                fit: BoxFit.contain,
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            dataNumber,
            textAlign: TextAlign.left,
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
              color: Color(0xFFD03131),
            ),
          )
        ],
      ),
    );
  }
}
