import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatefulWidget {
  final int defaultSelectedIndex;
  final Function(int) onChange;
  final List<String> iconList;
  final List<String> textList;
  final Color backgroundColor;
  final Color selectedColor;
  final Color unselectedColor;
  final Color selectedBgColor;
  final Color unselectedBgColor;
  final double radius;
  final double sizeIcon;
  final bool showLabel;

  const CustomBottomNavBar({
    super.key,
    this.defaultSelectedIndex = 0,
    required this.onChange,
    required this.iconList,
    required this.textList,
    this.backgroundColor = const Color(0xFF333333),
    this.selectedColor = const Color(0xFFD03131),
    this.unselectedColor = const Color(0xFFC5C5C5),
    this.selectedBgColor = const Color(0xFFF3F3F3),
    this.unselectedBgColor = const Color(0xFFFFFFFF),
    this.radius = 0.0,
    this.sizeIcon = 27,
    this.showLabel = true,
  });

  @override
  // ignore: library_private_types_in_public_api
  _CustomBottomNavBarState createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;
  List<String> _iconList = [];
  List<String> _textList = [];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.defaultSelectedIndex;
    _iconList = widget.iconList;
    _textList = widget.textList;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> _navBarItemList = [];

    for (var i = 0; i < _iconList.length; i++) {
      _navBarItemList.add(buildNavBarItem(_iconList[i], i, _textList[i]));
    }

    return Container(
      padding: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(widget.radius),
            topRight: Radius.circular(widget.radius)),
      ),
      child: Row(
        children: _navBarItemList,
      ),
    );
  }

  Widget buildNavBarItem(String icon, int index, String text) {
    return GestureDetector(
        onTap: () {
          widget.onChange(index);
          _selectedIndex = index;
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: _selectedIndex == index
                      ? widget.selectedBgColor
                      : widget.unselectedBgColor),
              width: MediaQuery.of(context).size.width / _iconList.length,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: widget.sizeIcon,
                    padding: const EdgeInsets.only(bottom: 15, top: 16),
                    child: SvgPicture.asset(
                      icon,
                      // ignore: deprecated_member_use
                      color: _selectedIndex == index
                          ? widget.selectedColor
                          : widget.unselectedColor,
                      width: widget.sizeIcon,
                      height: widget.sizeIcon,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Visibility(
                    visible: widget.showLabel,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      child: Text(
                        '$text',
                        style: TextStyle(
                            fontSize: 14,
                            color: _selectedIndex == index
                                ? widget.selectedColor
                                : widget.unselectedColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              child: _selectedIndex == index
                  ? selectedIndicator()
                  : unselectedIndicator(),
            ),
          ],
        ));
  }

  Widget selectedIndicator() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      width: MediaQuery.of(context).size.width / _iconList.length,
      height: 5,
      margin: const EdgeInsets.only(top: 0),
      decoration: BoxDecoration(
        color: widget.selectedColor,
      ),
    );
  }

  Widget unselectedIndicator() {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      width: MediaQuery.of(context).size.width / _iconList.length,
      height: 0,
      margin: const EdgeInsets.only(top: 0),
      color: Colors.transparent,
    );
  }
}
