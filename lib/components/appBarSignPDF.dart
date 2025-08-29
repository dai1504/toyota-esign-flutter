import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// ignore: must_be_immutable
class MyAppBarSign extends StatefulWidget implements PreferredSizeWidget {
  final String title;

  const MyAppBarSign({
    super.key,
    required this.title,
  });

  // @override
  // Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  // ignore: library_private_types_in_public_api
  _MyAppBarSignState createState() => _MyAppBarSignState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MyAppBarSignState extends State<MyAppBarSign> {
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
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: Color(0xFF333333),
      ),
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
              'assets/images/icons/29.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: const Color(0xFF333333),
            ),
          ),
        ],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        right: 20,
        top: 10,
        bottom: 10,
      ),
      margin: const EdgeInsets.only(
        bottom: 10,
        top: 0,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F3F3),
        borderRadius: BorderRadius.all(
            isSearching ? const Radius.circular(50) : const Radius.circular(0)),
      ),
      // ignore: avoid_unnecessary_containers
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _buildActions(),
        ),
      ),
    );
  }
}
