import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/icon_ham.dart';
import 'package:modernlogintute/components/notification.dart';
import 'package:modernlogintute/screen/esign.dart';

// ignore: must_be_immutable
class MyAppBarContent extends StatefulWidget implements PreferredSizeWidget {
  final String title;

  const MyAppBarContent({
    super.key,
    required this.title,
  });

  // @override
  // Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  // ignore: library_private_types_in_public_api
  _MyAppBarContentState createState() => _MyAppBarContentState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MyAppBarContentState extends State<MyAppBarContent> {
  final TextEditingController _searchQuery = TextEditingController();
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchQuery.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchQuery.dispose();
    super.dispose();
  }

  // ignore: unused_element
  Widget _buildAppBarTitle() {
    return Text(
      widget.title,
      textAlign: TextAlign.left,
    );
  }

  List<Widget> _buildActions() {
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
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              'assets/images/icons/14.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              'assets/images/icons/15.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              'assets/images/icons/16.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: Colors.white,
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              'assets/images/icons/24.svg',
              width: 20,
              height: 20,
              fit: BoxFit.fitWidth,
              color: Colors.white,
            ),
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
