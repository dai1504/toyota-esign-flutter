import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomSlidablePane extends StatelessWidget {
  final String iconPath;
  final Color colorIcon;
  final String text;

  const CustomSlidablePane({
    super.key,
    required this.iconPath,
    required this.colorIcon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        color: Color(0xFFE6E6E6),
        border: BorderDirectional(
          end: BorderSide(
            width: 1,
            color: Colors.white,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            color: colorIcon,
            width: 15,
            fit: BoxFit.contain,
            height: 15,
          ),
          const SizedBox(
            height: 5,
          ),
          Flexible(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                height: 1,
              ),
            ),
          )
        ],
      ),
    );
  }
}
