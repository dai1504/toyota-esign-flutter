import 'package:flutter/material.dart';

class LabeledInput extends StatefulWidget {
  final String labelText;
  final String hintText;
  final TextInputType inputType;

  const LabeledInput(
      {required this.labelText,
      required this.hintText,
      required this.inputType});

  @override
  _LabeledInputState createState() => _LabeledInputState();
}

class _LabeledInputState extends State<LabeledInput> {
  FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: _focusNode,
      keyboardType: widget.inputType,
      decoration: InputDecoration(
        disabledBorder: null,
        floatingLabelAlignment: FloatingLabelAlignment.start,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: widget.labelText,
        labelStyle: TextStyle(
          color: _isFocused ? Colors.blue : Colors.grey,
        ),
        hintText: widget.hintText,
        border: OutlineInputBorder(),
      ),
    );
  }
}
