import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationIcon extends StatelessWidget {
  final String iconData;
  final int notificationCount;

  const NotificationIcon(
      {Key? key, required this.iconData, this.notificationCount = 0})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 5, top: 5),
      child: Stack(children: [
        // ignore: avoid_unnecessary_containers
        Container(
          height: 30,
          padding: const EdgeInsets.fromLTRB(0, 5, 5, 0),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            iconData,
            width: 25,
            height: 25,
            fit: BoxFit.contain,
          ),
        ),

        if (notificationCount > 0)
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(3),
              ),
              constraints: const BoxConstraints(
                minWidth: 15,
                minHeight: 15,
              ),
              child: Text(
                '$notificationCount',
                style: const TextStyle(
                    color: Colors.red,
                    fontSize: 10,
                    fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ]),
    );
  }
}
