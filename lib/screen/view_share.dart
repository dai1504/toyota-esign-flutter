// ignore: unused_import
// ignore_for_file: avoid_unnecessary_containers

// ignore: unused_import
import 'package:accordion/controllers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/appBarShare.dart';
import 'package:select_dialog/select_dialog.dart';

class UserModel {
  final int id;
  final String name;
  final String image;
  final String job;
  final String email;

  UserModel({
    required this.id,
    required this.name,
    required this.image,
    required this.email,
    required this.job,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"],
      image: json["image"],
      email: json["email"],
      job: json["job"],
    );
  }

  static List<UserModel> fromJsonList(List list) {
    return list.map((item) => UserModel.fromJson(item)).toList();
  }

  @override
  String toString() => name;

  @override
  operator ==(o) => o is UserModel && o.id == id;
}

// ignore: camel_case_types
class viewShare extends StatefulWidget {
  const viewShare({super.key});

  @override
  _viewShareState createState() => _viewShareState();
}

// ignore: camel_case_types
class _viewShareState extends State<viewShare> {
  static List<UserModel> ex4 = [];
  List<UserModel> ex5 = [
    UserModel(
        id: 1,
        name: "David Smith",
        image: "assets/images/a-1.png",
        email: "david.smith@toyotavn.com.vn",
        job: "Financial Manager"),
    UserModel(
        id: 2,
        name: "David Kings",
        image: "assets/images/a-2.png",
        email: "david.kings@toyotavn.com.vn",
        job: "IT Support"),
    UserModel(
        id: 3,
        name: "David Ersken",
        image: "assets/images/a-3.png",
        email: "david.ersken@toyotavn.com.vn",
        job: "Director of Sales"),
    UserModel(
        id: 4,
        name: "David Ersken",
        image: "assets/images/a-3.png",
        email: "david.ersken@toyotavn.com.vn",
        job: "Director of Sales"),
    UserModel(
        id: 5,
        name: "David Ersken",
        image: "assets/images/a-3.png",
        email: "david.ersken@toyotavn.com.vn",
        job: "Director of Sales"),
    UserModel(
        id: 6,
        name: "David Ersken",
        image: "assets/images/a-3.png",
        email: "david.ersken@toyotavn.com.vn",
        job: "Director of Sales"),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFD03131),
        appBar: const MyAppBarShare(
          title: 'Share',
        ),
        body: Container(
          width: double.infinity,
          margin: const EdgeInsets.only(
            top: 15,
          ),
          padding: const EdgeInsets.only(
            top: 24,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(
                      width: double.maxFinite,
                      padding: const EdgeInsets.only(
                        left: 24,
                        right: 24,
                        bottom: 24,
                      ),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFD9D9D9),
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                            margin: const EdgeInsets.only(
                              bottom: 15,
                            ),
                            decoration: const BoxDecoration(
                              color: Color(0xFFE0A64E),
                              borderRadius: BorderRadius.all(
                                Radius.circular(5),
                              ),
                            ),
                            child: const Text(
                              'Waiting',
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white),
                            ),
                          ),
                          const Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Deloying the production plan in the first quarter of 2023',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Row(
                            children: [
                              SizedBox(
                                width: 40,
                                height: 40,
                                child: CircleAvatar(
                                  backgroundColor: Color(0xFFFFFFFF),
                                  radius: 50.0,
                                  backgroundImage: AssetImage(
                                    'assets/images/avatar.png',
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Andrew Ainsley',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Admin',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 12,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            // maxLines: 1,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.only(
                          top: 20,
                          left: 24,
                          right: 24,
                          bottom: 20,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Color(0xFFD9D9D9),
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 50,
                              child: Text(
                                'Share with',
                                style: TextStyle(
                                  color: Color(0xFF979797),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: GridView(
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                padding: const EdgeInsets.all(0),
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 3,
                                  mainAxisSpacing: 6,
                                  mainAxisExtent: 50,
                                  childAspectRatio: 3 / 1.0,
                                ),
                                children: List.generate(
                                  ex4.length,
                                  (index) {
                                    return Container(
                                      padding: const EdgeInsets.all(6),
                                      height: 52,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: const Color(0xFFF3F3F3),
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: 40,
                                            height: 40,
                                            child: CircleAvatar(
                                              backgroundImage:
                                                  AssetImage(ex4[index].image),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        ex4[index].name,
                                                        style: const TextStyle(
                                                            fontSize: 14,
                                                            color: Color(
                                                                0xFF333333),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 3,
                                                ),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        ex4[index].job,
                                                        style: const TextStyle(
                                                            fontSize: 10,
                                                            color: Color(
                                                                0xFF7D7D7D),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w400),
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                              width: 30,
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: GestureDetector(
                                child: SvgPicture.asset(
                                  'assets/images/icons/add.svg',
                                  width: 20,
                                  height: 23,
                                  fit: BoxFit.contain,
                                ),
                                onTap: () {
                                  SelectDialog.showModal<UserModel>(
                                    context,
                                    label: "Signer",
                                    // selectedValue: null,
                                    multipleSelectedValues: ex4,
                                    // multipleSelectedValues: ex5,
                                    items: ex5,
                                    itemBuilder:
                                        (context, item, bool isSelected) {
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 10,
                                        ),
                                        margin: const EdgeInsets.only(top: 10),
                                        decoration: !isSelected
                                            ? BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: const Color(0xFFF3F3F3),
                                                border: Border.all(
                                                  color:
                                                      const Color(0xFFF3F3F3),
                                                ),
                                              )
                                            : BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: const Color(0xFFF3F3F3),
                                                border: Border.all(
                                                  color:
                                                      const Color(0xFFD03131),
                                                ),
                                              ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              width: 40,
                                              height: 40,
                                              child: CircleAvatar(
                                                backgroundImage: item.image ==
                                                        null
                                                    ? null
                                                    : AssetImage(item.image),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          item.name,
                                                          style: const TextStyle(
                                                              fontSize: 16,
                                                              color: Color(
                                                                  0xFF333333),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          item.email,
                                                          style: const TextStyle(
                                                              fontSize: 12,
                                                              color: Color(
                                                                  0xFF333333),
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            SizedBox(
                                                width: 80,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        item.job,
                                                        textAlign:
                                                            TextAlign.right,
                                                        style: const TextStyle(
                                                            color: Color(
                                                                0xFFA6A6A6),
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700),
                                                      ),
                                                    ),
                                                  ],
                                                )),

                                            // ListTile(
                                            //   leading: CircleAvatar(
                                            //       backgroundImage: item.image ==
                                            //               null
                                            //           ? null
                                            //           : AssetImage(item.image)),
                                            //   title: Text(item.name),
                                            //   subtitle: Text(item.job),
                                            // ),
                                          ],
                                        ),
                                      );
                                    },
                                    onMultipleItemsChange:
                                        (List<UserModel> selected) {
                                      setState(
                                        () {
                                          ex4 = selected;
                                          print(selected);
                                        },
                                      );
                                    },
                                    okButtonBuilder: (context, onPressed) {
                                      return Align(
                                        alignment: Alignment.centerRight,
                                        child: FloatingActionButton(
                                          backgroundColor:
                                              const Color(0xFFD03131),
                                          onPressed: onPressed,
                                          mini: true,
                                          child: const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),

                            // const Expanded(
                            //   child: TextField(
                            //     decoration: InputDecoration(
                            //       border: InputBorder.none,
                            //     ),
                            //   ),
                            // )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  bottom: 50,
                  left: 20,
                  right: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigator.of(context, rootNavigator: true)
                        //     .pop();
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Center(
                              child: Stack(
                                children: [
                                  const SizedBox(
                                    height: 50,
                                  ),
                                  Container(
                                    // constraints: const BoxConstraints.tightFor(),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                    ),
                                    child: Wrap(
                                      children: [
                                        Container(
                                          margin:
                                              const EdgeInsets.only(top: 55),
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(10),
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 0,
                                                color: Color(0xFF5FCC89),
                                                offset: Offset(0, -4),
                                              ),
                                            ],

                                            // border: Border(
                                            //   top: BorderSide(
                                            //     color: Color(0xFFD03131),
                                            //     width: 2,
                                            //   ),
                                            // ),
                                          ),
                                          padding: const EdgeInsets.all(30),
                                          child: Wrap(
                                            children: [
                                              const SizedBox(
                                                width: double.maxFinite,
                                                height: 50,
                                              ),
                                              const Row(
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      'Document Successfully Shared',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 24,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors.black,
                                                        decoration:
                                                            TextDecoration.none,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              const SizedBox(
                                                width: double.maxFinite,
                                                height: 40,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        Navigator.of(context,
                                                                rootNavigator:
                                                                    true)
                                                            .pop();
                                                      },
                                                      child: Container(
                                                        alignment:
                                                            Alignment.center,
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 15,
                                                          vertical: 15,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      100),
                                                          border: Border.all(
                                                            color: const Color(
                                                                0xFFB4B4B4),
                                                          ),
                                                        ),
                                                        child: const Text(
                                                          'Go Back',
                                                          style: TextStyle(
                                                            decorationColor:
                                                                Colors.white,
                                                            color: Color(
                                                                0xFF333333),
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned.fill(
                                    top: 0,
                                    child: Align(
                                      alignment: Alignment.topCenter,
                                      child: Container(
                                        width: 111,
                                        height: 111,
                                        padding: const EdgeInsets.all(34),
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(200),
                                          ),
                                          color: Color(0xFF5FCC89),
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 24,
                                              offset: Offset(4, 8),
                                              color: Color.fromRGBO(
                                                  255, 75, 75, 0.25),
                                            ),
                                          ],
                                        ),
                                        child: SvgPicture.asset(
                                          'assets/images/icons/28.svg',
                                          color: Colors.white,
                                          width: 44,
                                          height: 44,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 35,
                          vertical: 20,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD03131),
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 24,
                              offset: Offset(4, 8),
                              color: Color.fromRGBO(255, 75, 75, 0.25),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/images/icons/26.svg',
                              width: 16,
                              height: 16,
                              fit: BoxFit.contain,
                              color: Colors.white,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            const Text(
                              'Send',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
