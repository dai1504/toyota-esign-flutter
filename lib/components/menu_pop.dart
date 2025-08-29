import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PopupMenu extends StatefulWidget {
  const PopupMenu({super.key});

  @override
  State<PopupMenu> createState() => _PopupMenuState();
}

class _PopupMenuState extends State<PopupMenu> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      // ignore: prefer_const_constructors
      offset: Offset(0, 50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      icon: SvgPicture.asset(
        'assets/images/icons/25.svg',
        width: 24,
        height: 24,
        fit: BoxFit.contain,
        color: Colors.white,
      ),
      // Callback that sets the selected popup menu item.
      onSelected: (value) {
        if (value == 1) {
          // navigate to page 1
        } else if (value == 2) {
          // navigate to page 2
        } else if (value == 3) {
          // navigate to page 2
        }
      },

      itemBuilder: (BuildContext context) {
        return [
          const PopupMenuItem(
            value: 1,
            child: Text('Edit Infomation'),
          ),
          const PopupMenuItem(
            height: 1,
            child: Divider(
              height: 1,
              color: Colors.black38,
            ),
          ),
          const PopupMenuItem(
            value: 2,
            child: Text('Change Password'),
          ),
          const PopupMenuItem(
            height: 1,
            child: Divider(
              height: 1,
              color: Colors.black38,
            ),
          ),
          const PopupMenuItem(
            value: 2,
            child: Text('Sign Out'),
          ),
        ];
      },
    );
  }
}
