import 'package:flutter/material.dart';

class MyButton extends StatefulWidget {
  final String text;
  final bool isEnabled;
  final VoidCallback onPressed;

  MyButton({
    required this.text,
    this.isEnabled = true,
    required this.onPressed,
  });

  @override
  _MyButtonState createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.isEnabled ? widget.onPressed : null,
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: widget.isEnabled
                ? _isPressed
                    ? Color(0xFFDEDCDC)
                    : Color(0xFFD03131)
                : Color(0xFFDEDCDC),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          margin: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
          child: Center(
            child: Text(
              widget.text,
              style: TextStyle(
                color: widget.isEnabled
                    ? _isPressed
                        ? Color(0xFF7E7E7E)
                        : Color(0xFFFFFFFF)
                    : Color(0xFF7E7E7E),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          )),
    );
  }
}
