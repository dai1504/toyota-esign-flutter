// ignore_for_file: override_on_non_overriding_member

import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

// ignore: camel_case_types, must_be_immutable
class myDropdownButtonCustom extends StatefulWidget {
  // String dropdownValue;
  const myDropdownButtonCustom({
    super.key,
  });

  @override
  State<myDropdownButtonCustom> createState() => _myDropdownButtonCustomState();
}

// ignore: camel_case_types
class _myDropdownButtonCustomState extends State<myDropdownButtonCustom> {
  String? dropdownValue1;
  String? dropdownValue2;

  String? initialValue;

  final String hinText1 = 'File Type';
  final List<String> list1 = [
    'Administrative',
    'Sales Report',
    'Document 1',
    'Document 2'
  ];

  final String hinText2 = 'System';
  final List<String> list2 = [
    'BTS',
    'Budget',
    'System 1',
    'System 2',
  ];
  @override
  void initState() {
    super.initState();
    dropdownValue1 = initialValue;
    dropdownValue2 = initialValue;
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Container(
            child: Row(
              children: [
                Flexible(
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            value: dropdownValue1,
                            isExpanded: true,
                            hint: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    hinText1,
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
                                dropdownValue1 = value!;
                                print(dropdownValue1);
                              });
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 40,
                              width: 105,
                              padding:
                                  const EdgeInsets.only(left: 14, right: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.white,
                                // ignore: prefer_const_constructors
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromRGBO(51, 51, 51, 0.05),
                                    spreadRadius: 1,
                                    blurRadius: 15,
                                    offset: Offset(
                                        5, 5), // changes position of shadow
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
                                    offset: Offset(
                                        5, 5), // changes position of shadow
                                  ),
                                ],
                              ),
                              elevation: 16,
                              offset: const Offset(0, 40),
                              scrollbarTheme: ScrollbarThemeData(
                                radius: const Radius.circular(40),
                                thickness: MaterialStateProperty.all<double>(6),
                                thumbVisibility:
                                    MaterialStateProperty.all<bool>(true),
                              ),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.only(left: 8, right: 8),
                            ),
                            selectedItemBuilder: (BuildContext context) {
                              return list1.map<Widget>((String item) {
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
                            items: list1
                                .map(
                                  (item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Container(
                                      width: 134,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          color: dropdownValue1 == item
                                              ? const Color(
                                                  0xFFFFE2E2) // selected item background color
                                              : null,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(4))),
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
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton2<String>(
                            value: dropdownValue2,
                            isExpanded: true,
                            hint: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    hinText2,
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
                                dropdownValue2 = value!;
                                print(dropdownValue2);
                              });
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 40,
                              width: 105,
                              padding:
                                  const EdgeInsets.only(left: 14, right: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(50),
                                color: Colors.white,
                                // ignore: prefer_const_constructors
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromRGBO(51, 51, 51, 0.05),
                                    spreadRadius: 1,
                                    blurRadius: 15,
                                    offset: Offset(
                                        5, 5), // changes position of shadow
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
                                    offset: Offset(
                                        5, 5), // changes position of shadow
                                  ),
                                ],
                              ),
                              elevation: 16,
                              offset: const Offset(0, 40),
                              scrollbarTheme: ScrollbarThemeData(
                                radius: const Radius.circular(40),
                                thickness: MaterialStateProperty.all<double>(6),
                                thumbVisibility:
                                    MaterialStateProperty.all<bool>(true),
                              ),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.only(left: 8, right: 8),
                            ),
                            selectedItemBuilder: (BuildContext context) {
                              return list2.map<Widget>((String item) {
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
                            items: list2
                                .map(
                                  (item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Container(
                                      width: 134,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                          color: dropdownValue2 == item
                                              ? const Color(
                                                  0xFFFFE2E2) // selected item background color
                                              : null,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(4))),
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
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              dropdownValue1 = initialValue;
              dropdownValue2 = initialValue;
            });
          },
          child: Container(
            height: 42,
            margin: const EdgeInsets.only(left: 40),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            alignment: AlignmentDirectional.center,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(50)),
              border: Border.all(
                color: const Color(0xFFD9D9D9),
                style: BorderStyle.solid,
                width: 1,
              ),
            ),
            child: const Text(
              'Clear',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF333333),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
