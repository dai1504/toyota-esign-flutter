import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/content_box_required.dart';

// ignore: camel_case_types
class requiredData extends StatefulWidget {
  final int defaultSelectedIndex;
  final Function(int) onChange;
  final int itemCount;
  const requiredData({
    super.key,
    this.itemCount = 1000,
    this.defaultSelectedIndex = 0,
    required this.onChange,
  });
  @override
  // ignore: library_private_types_in_public_api
  _requiredDataState createState() => _requiredDataState();
}

// ignore: camel_case_types
class _requiredDataState extends State<requiredData> {
  List<dynamic> _dataList = [];
  List<dynamic> _filteredList = [];
  // ignore: unused_field
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadDataFromJson();
    _selectedIndex = widget.defaultSelectedIndex;
  }

  void _loadDataFromJson() async {
    String jsonData = await DefaultAssetBundle.of(context)
        .loadString('assets/data/request.json');
    setState(() {
      _dataList = json.decode(jsonData);
      _filteredList = List.from(_dataList.take(widget.itemCount));
      // _filteredList = List.from(_dataList);
    });
  }

  void _onNavBarItemClicked(int index) {
    switch (index) {
      case 0:
        _filteredList = List.from(_dataList);
        break;
      case 1:
        _filteredList =
            _dataList.where((item) => item['status'] == 'Requested').toList();
        break;
      case 2:
        _filteredList =
            _dataList.where((item) => item['status'] == 'Waiting').toList();
        break;
      case 3:
        _filteredList =
            _dataList.where((item) => item['status'] == 'Done').toList();
        break;
      default:
        _filteredList = List.from(_dataList);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          // ignore: avoid_unnecessary_containers
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFFFFFFF),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            // height: 50,
            child: Row(
              // scrollDirection: Axis.horizontal,
              children: [
                _buildNavBarItem(0, 'assets/images/icons/19.svg', "All"),
                _buildNavBarItem(1, 'assets/images/icons/20.svg', "Request"),
                _buildNavBarItem(2, 'assets/images/icons/14.svg', "Waiting"),
                _buildNavBarItem(3, 'assets/images/icons/22.svg', "Done"),
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              itemCount: _filteredList.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: ContentBoxRequest(
                        image: _filteredList[index]['avatar'],
                        date: _filteredList[index]['date'],
                        link: _filteredList[index]['link'],
                        title: _filteredList[index]['name'],
                        status: _filteredList[index]['status'],
                        desc: _filteredList[index]['desc'],
                      ),
                    )
                  ],
                );
              },
            ),
          )
          // ignore: avoid_unnecessary_containers
        ],
      ),
    );
  }

  Widget _buildNavBarItem(int index, String iconPath, String title) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _onNavBarItemClicked(index);
          _selectedIndex = index;
          widget.onChange(index);
          setState(() {
            print('aa');
          });
          Slidable.of(context)?.close();
        },
        child: Container(
          padding: const EdgeInsets.only(top: 15),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: index == 0
                  ? const Radius.circular(20)
                  : const Radius.circular(0),
              topRight: index == 3
                  ? const Radius.circular(20)
                  : const Radius.circular(0),
            ),
            color: _selectedIndex == index
                ? Colors.white
                : const Color(0xFFEE9A9A),
          ),
          child: Column(
            children: [
              SvgPicture.asset(
                iconPath,
                // ignore: deprecated_member_use
                color: _selectedIndex == index
                    ? const Color(0xFFD03131)
                    : const Color(0xFFAF4D4D),
                width: 16,
                height: 16,
                fit: BoxFit.contain,
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _selectedIndex == index
                      ? const Color(0xFF000000)
                      : const Color(0xFFAF4D4D),
                ),
              ),
              SizedBox(
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  height: 2,
                  color: _selectedIndex == index
                      ? const Color(0xFFD03131)
                      : Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
