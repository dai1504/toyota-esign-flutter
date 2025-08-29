import 'package:flutter/material.dart';

class TitleViewAll extends StatelessWidget {
  final String title;
  final String linkText;
  const TitleViewAll({super.key, required this.title, this.linkText = ''});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        GestureDetector(
          onTap: () {
            // do something when the text is clicked
          },
          child: Text(
            linkText,
            style: const TextStyle(
                color: Color(0xFFD03131),
                fontSize: 16,
                fontWeight: FontWeight.w600),
          ),
        )
      ],
    );
  }
}
