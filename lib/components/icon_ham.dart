import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HamIcon extends StatefulWidget {
  final String iconPath;
  final VoidCallback onPressed;

  const HamIcon({
    super.key,
    required this.iconPath,
    required this.onPressed,
  });

  @override
  // ignore: library_private_types_in_public_api
  _HamIconState createState() => _HamIconState();
}

class _HamIconState extends State<HamIcon> {
  @override
  Widget build(BuildContext context) {
    // ignore: avoid_unnecessary_containers
    return Container(
      margin: const EdgeInsets.only(right: 25),
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: SvgPicture.asset(
            widget.iconPath,
            // ignore: deprecated_member_use
            color: Colors.white,
            width: 22,
            height: 20,
            fit: BoxFit.contain,
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}
