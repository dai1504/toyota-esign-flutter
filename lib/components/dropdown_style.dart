// ignore_for_file: override_on_non_overriding_member

import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

// ignore: camel_case_types, must_be_immutable
class myDropdownButtonStyle extends StatefulWidget {
  // String dropdownValue;
  final String hinText;
  final List<String> list;
  late final String? initialTest;
  final Function(String) clear;
  String? reset;

  // static void clear() {
  //   // ignore: unused_local_variable
  //   final String? initialTest;
  // }

  myDropdownButtonStyle({
    super.key,
    required this.hinText,
    required this.list,
    required this.initialTest,
    this.reset,
    required this.clear,
  });

  @override
  State<myDropdownButtonStyle> createState() => _myDropdownButtonStyleState();
}

// ignore: camel_case_types
class _myDropdownButtonStyleState extends State<myDropdownButtonStyle> {
  String? _selectedItem;

  // wi clear() {
  //   print('Static function called');
  // }

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.initialTest;
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    widget.clear(_selectedItem!);
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          value: _selectedItem,
          isExpanded: true,
          hint: Row(
            children: [
              Expanded(
                child: Text(
                  widget.hinText,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          iconStyleData: const IconStyleData(
            iconSize: 14,
            iconEnabledColor: Colors.black,
            iconDisabledColor: Color(0xFFD03131),
            icon: Icon(Icons.expand_more),
          ),
          style: const TextStyle(
            color: Color(0xFF333333),
            fontSize: 14,
          ),
          onChanged: (value) {
            setState(() {
              _selectedItem = value;
              print(_selectedItem);
            });
          },
          buttonStyleData: ButtonStyleData(
            height: 40,
            width: 105,
            padding: const EdgeInsets.only(left: 14, right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: Colors.white,
              // ignore: prefer_const_constructors
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(51, 51, 51, 0.05),
                  spreadRadius: 1,
                  blurRadius: 15,
                  offset: Offset(5, 5), // changes position of shadow
                ),
              ],
            ),
            elevation: 2,
          ),
          dropdownStyleData: DropdownStyleData(
            width: 150,
            padding: null,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(51, 51, 51, 0.15),
                  spreadRadius: 0,
                  blurRadius: 25,
                  offset: Offset(5, 5), // changes position of shadow
                ),
              ],
            ),
            elevation: 16,
            offset: const Offset(0, 40),
            scrollbarTheme: ScrollbarThemeData(
              radius: const Radius.circular(40),
              thickness: MaterialStateProperty.all<double>(6),
              thumbVisibility: MaterialStateProperty.all<bool>(true),
            ),
          ),
          menuItemStyleData: const MenuItemStyleData(
            height: 40,
            padding: EdgeInsets.only(left: 8, right: 8),
          ),
          selectedItemBuilder: (BuildContext context) {
            return widget.list.map<Widget>((String item) {
              return Container(
                // ignore: sort_child_properties_last
                alignment: AlignmentDirectional.centerStart,
                // ignore: sort_child_properties_last
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                decoration: const BoxDecoration(
                  color: Colors
                      .white, // Change the color here for selected menu item background
                ),
              );
            }).toList();
          },
          items: widget.list
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Container(
                    width: 134,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: _selectedItem == item
                            ? const Color(
                                0xFFFFE2E2) // selected item background color
                            : null,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(4))),
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
