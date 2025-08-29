import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:modernlogintute/components/content_box_waiting.dart';

class FullScreenSearchBarWithData extends StatefulWidget {
  const FullScreenSearchBarWithData({super.key});

  @override
  _FullScreenSearchBarWithDataState createState() =>
      _FullScreenSearchBarWithDataState();
}

class _FullScreenSearchBarWithDataState
    extends State<FullScreenSearchBarWithData> {
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _data = [];
  final List<String> list1 = [
    'Administrative',
    'Sales Report',
    'Document 1',
    'Document 2'
  ];
  List<dynamic> _dataList = [];
  List<dynamic> _filteredList = [];

  void setResults(String query) {}

  @override
  void initState() {
    super.initState();
    _loadData();
    _loadDataFromJson();
  }

  void _loadData() async {
    String jsonString =
        await rootBundle.loadString('assets/data/user_search.json');
    List<dynamic> jsonData = json.decode(jsonString);

    setState(() {
      _data = jsonData.cast<Map<String, dynamic>>();
    });
  }

  void _loadDataFromJson() async {
    String jsonData = await DefaultAssetBundle.of(context)
        .loadString('assets/data/waiting.json');
    setState(() {
      _dataList = json.decode(jsonData);
      _filteredList = List.from(_dataList.take(jsonData.length));
      // _filteredList = List.from(_dataList);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFD03131),
        toolbarHeight: 80,
        elevation: 0.0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: TextField(
          controller: _searchController,
          // autofocus: true,
          decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(100),
              ),
              borderSide: BorderSide(color: Colors.white),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(100),
              ),
              borderSide: BorderSide(color: Colors.white),
            ),
            hintText: 'Search...',
            hintStyle: TextStyle(
              color: Color.fromRGBO(0, 0, 0, 0.4),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(100),
              ),
              borderSide: BorderSide(color: Colors.white),
            ),
          ),
          style: const TextStyle(color: Colors.black, fontSize: 14.0),
          onChanged: (value) {
            setState(() {});
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              setState(() {});
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: const Color(0xFFD03131),
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                bottom: 15,
              ),
              child: Wrap(
                spacing: 5,
                runSpacing: 5,
                children: List.generate(
                  list1.length,
                  (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _searchController.text = list1[index];
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: const BoxDecoration(
                          color: Color.fromARGB(255, 161, 21, 21),
                          borderRadius: BorderRadius.all(
                            Radius.circular(50),
                          ),
                        ),
                        child: Text(
                          list1[index],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            _buildSearchResults(),
            _buildSearchResultsContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width,
      height: 130,
      child: ListView.separated(
        padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
        itemCount: _data.length,
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        separatorBuilder: (context, index) => const SizedBox(
          height: 5,
          width: 5,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                _searchController.text = _data[index]['name'];

                String query = _searchController.text;
                List<Map<String, dynamic>> results = _data
                    .where((data) => data['name']
                        .toLowerCase()
                        .contains(query.toLowerCase()))
                    .toList();
              });
            },
            child: SizedBox(
              width: 100,
              height: 100,
              child: Column(
                children: [
                  SizedBox(
                    width: 60,
                    height: 60,
                    child: CircleAvatar(
                      backgroundImage: AssetImage(_data[index]['avatar']),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Expanded(
                    child: Text(
                      _data[index]['name'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF333333),
                          fontWeight: FontWeight.w600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchResultsContent() {
    String query = _searchController.text;
    List<Map<String, dynamic>> results = _data
        .where((data) =>
            data['name'].toLowerCase().contains(query.toLowerCase()) ||
            data['desc'].toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Expanded(
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        shrinkWrap: true,
        // physics: const NeverScrollableScrollPhysics(),
        itemCount: results.length,
        itemBuilder: (BuildContext context, int index) {
          return Column(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 15),
                child: ContentBoxWaiting(
                  image: results[index]['avatar'],
                  date: results[index]['date'],
                  link: results[index]['link'],
                  title: results[index]['name'],
                  status: results[index]['status'],
                  desc: results[index]['desc'],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
