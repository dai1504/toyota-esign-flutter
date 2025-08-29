import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:modernlogintute/pages/data_widget/waiting_data.dart';

// ignore: camel_case_types
class myDocument extends StatefulWidget {
  const myDocument({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _myDocumentState createState() => _myDocumentState();
}

// ignore: camel_case_types
class _myDocumentState extends State<myDocument> {
  // ignore: unused_field
  int _selectedIndex = 0;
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
            waitingData(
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
