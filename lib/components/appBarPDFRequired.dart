import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/screen/view_history.dart';
import 'package:modernlogintute/screen/view_share.dart';

// ignore: must_be_immutable
class MyAppBarPDFRequired extends StatefulWidget {
  const MyAppBarPDFRequired({
    super.key,
  });

  // @override
  // Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  // ignore: library_private_types_in_public_api
  _MyAppBarPDFRequiredState createState() => _MyAppBarPDFRequiredState();
}

class _MyAppBarPDFRequiredState extends State<MyAppBarPDFRequired> {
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
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFF39BB6B),
                ),
                borderRadius: const BorderRadius.all(
                  Radius.circular(50),
                ),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/images/icons/18.svg',
                    width: 13,
                    height: 13,
                    fit: BoxFit.contain,
                    color: const Color(0xFF39BB6B),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    'Sign',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color(0xFFD03131),
                ),
                borderRadius: const BorderRadius.all(
                  Radius.circular(50),
                ),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/images/icons/17.svg',
                    width: 13,
                    height: 13,
                    fit: BoxFit.contain,
                    color: const Color(0xFFD03131),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    'Reject',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const viewHistory(),
                ),
              );
            },
            child: SvgPicture.asset(
              'assets/images/icons/14.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: const Color(0xFF333333),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const viewShare(),
                ),
              );
            },
            child: SvgPicture.asset(
              'assets/images/icons/16.svg',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: const Color(0xFF333333),
            ),
          ),
          const SizedBox(
            width: 20,
          ),
          GestureDetector(
            onTap: () {},
            child: SvgPicture.asset(
              'assets/images/icons/down.svg',
              width: 20,
              height: 20,
              fit: BoxFit.fitWidth,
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
      padding: const EdgeInsets.only(
        bottom: 20,
        top: 20,
        right: 24,
        left: 10,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFF8F8F8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _buildActions(),
      ),
    );
  }
}
