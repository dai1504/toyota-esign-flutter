import 'package:flutter/material.dart';

import 'package:modernlogintute/components/notification.dart';
import 'package:modernlogintute/screen/search_page.dart';

// ignore: must_be_immutable
class MyAppBar extends StatefulWidget implements PreferredSizeWidget {
  const MyAppBar({
    super.key,
    required this.title,
  });

  final String title;

  // @override
  // Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  // ignore: library_private_types_in_public_api
  _MyAppBarState createState() => _MyAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MyAppBarState extends State<MyAppBar> {
  bool isSearching = false;

  final TextEditingController _searchQuery = TextEditingController();

  @override
  void dispose() {
    _searchQuery.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _searchQuery.addListener(() {
      setState(() {});
    });
  }

  // ignore: unused_element
  Widget _buildAppBarTitle() {
    return Text(
      widget.title,
      textAlign: TextAlign.left,
    );
  }

  List<Widget> _buildActions() {
    // if (isSearching) {
    //   return <Widget>[
    //     Expanded(
    //       child: TextField(
    //         controller: _searchQuery,
    //         autofocus: true,
    //         decoration: const InputDecoration(
    //           contentPadding:
    //               EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    //           filled: false,
    //           hintText: 'Search documents',
    //           hintStyle: TextStyle(
    //             color: Color.fromRGBO(0, 0, 0, 0.4),
    //           ),
    //           border: InputBorder.none,
    //         ),
    //         style: const TextStyle(color: Colors.black, fontSize: 14.0),
    //       ),
    //     ),
    //     IconButton(
    //       icon: const Icon(Icons.clear),
    //       color: Colors.black,
    //       onPressed: () {
    //         setState(() {
    //           _searchQuery.clear();
    //           isSearching = false;
    //         });
    //       },
    //     ),
    //   ];

    //   // return IconButton(
    //   //   icon: Icon(Icons.clear),
    //   //   onPressed: () {
    //   //     setState(() {
    //   //       _searchQuery.clear();
    //   //       isSearching = false;
    //   //     });
    //   //   },
    //   // );
    // }

    return <Widget>[
      Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          _buildAppBarTitle(),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // setState(() {
              //   isSearching = true;
              // });
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FullScreenSearchBarWithData()),
              );
            },
          ),
          const NotificationIcon(
            iconData: 'assets/images/icons/noti.svg',
            notificationCount: 1,
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFD03131),
      // toolbarHeight: 100,
      // bottomOpacity: 0.0,
      elevation: 0.0,
      title: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10, top: 15),
        decoration: BoxDecoration(
          color: isSearching ? Colors.white : const Color(0xFFD03131),
          borderRadius: BorderRadius.all(isSearching
              ? const Radius.circular(50)
              : const Radius.circular(0)),
        ),
        // ignore: avoid_unnecessary_containers
        child: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildActions(),
          ),
        ),
      ),
      automaticallyImplyLeading: false,
      // leading: IconButton(
      //   icon: const Icon(Icons.arrow_back),
      //   onPressed: () {
      //     Navigator.of(context).pop();
      //   },
      // ),
      // centerTitle: false,
      // title: isSearching ? _buildSearchField() : _buildAppBarTitle(),
      // actions: _buildActions(),
    );
  }
}
