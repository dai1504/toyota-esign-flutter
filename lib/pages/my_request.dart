import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:modernlogintute/pages/data_widget/request_data.dart';

// ignore: camel_case_types
class myRequired extends StatefulWidget {
  const myRequired({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _myRequiredState createState() => _myRequiredState();
}

// ignore: camel_case_types
class _myRequiredState extends State<myRequired> {
  // ignore: unused_field
  final int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD03131),
      body: Container(
        margin: const EdgeInsets.only(top: 15),
        padding: const EdgeInsets.only(top: 0),
        decoration: const BoxDecoration(
          color: Color(0xFFF8F8F8),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            requiredData(
              defaultSelectedIndex: 0,
              onChange: (index) {
                Slidable.of(context)?.close();
              },
            ),
          ],
        ),
      ),
    );
  }
}
