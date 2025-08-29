import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomIconButton extends StatefulWidget {
  final String iconPath;
  final VoidCallback onPressed;
  final bool isActive;
  final String text;

  const CustomIconButton({
    super.key,
    required this.iconPath,
    required this.onPressed,
    required this.text,
    this.isActive = false,
  });

  @override
  // ignore: library_private_types_in_public_api
  _CustomIconButtonState createState() => _CustomIconButtonState();
}

class _CustomIconButtonState extends State<CustomIconButton> {
  bool _isActive = false;

  @override
  void initState() {
    super.initState();
    _isActive = widget.isActive;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      onTapDown: (_) {
        setState(() {
          _isActive = true;
        });
      },
      onTapCancel: () {
        setState(() {
          _isActive = false;
        });
      },
      onTapUp: (_) {
        setState(() {
          _isActive = false;
        });
      },
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color:
                  _isActive ? const Color(0xFFD03131) : const Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                setState(() {
                  _isActive = !_isActive;
                });
                widget.onPressed();
              },
              icon: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: SvgPicture.asset(
                  widget.iconPath,
                  // ignore: deprecated_member_use
                  color: _isActive ? Colors.white : const Color(0xFFD03131),
                  width: 23,
                  height: 23,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.text,
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
