import 'package:flutter/material.dart';
import 'package:modernlogintute/components/dropdown_custom.dart';

// ignore: camel_case_types
class myDropdownButton extends StatefulWidget {
  const myDropdownButton({super.key});

  @override
  State<myDropdownButton> createState() => _myDropdownButtonState();
}

class _myDropdownButtonState extends State<myDropdownButton> {
  // String selectedOption;

  @override
  Widget build(BuildContext context) {
    return const myDropdownButtonCustom();
  }
}
