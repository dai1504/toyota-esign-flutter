import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';

class ContentBoxNoti extends StatefulWidget {
  final String image;
  final String date;
  final String title;
  final String desc;
  final bool link;
  final bool read;

  const ContentBoxNoti({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.date,
    this.link = false,
    this.read = true,
  });

  @override
  // ignore: library_private_types_in_public_api
  _ContentBoxNotiState createState() => _ContentBoxNotiState();
}

class CustomSlidableAction extends StatelessWidget {
  final String iconPath;
  final Color colorIcon;
  final VoidCallback onTap;
  final String text;

  const CustomSlidableAction({
    super.key,
    required this.iconPath,
    required this.colorIcon,
    required this.onTap,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: const BoxDecoration(
              color: Color(0xFFE6E6E6),
              border: BorderDirectional(
                end: BorderSide(
                  width: 1,
                  color: Colors.white,
                ),
              )),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                color: colorIcon,
                width: 17,
                fit: BoxFit.contain,
                height: 17,
              ),
              const SizedBox(
                height: 6,
              ),
              Flexible(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ContentBoxNotiState extends State<ContentBoxNoti> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          // ignore: avoid_print
          print('Notification');
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
        decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(51, 51, 51, 0.08),
              spreadRadius: 5,
              blurRadius: 25,
              offset: Offset(5, 5), // changes position of shadow
            ),
          ],
          border: Border.all(
            width: 1,
            color:
                widget.read ? const Color(0xFFFFFFFF) : const Color(0xFFD03131),
            style: BorderStyle.solid,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: const Color(0xFFFFFFFF),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
                child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 32,
                  height: 32,
                  child: CircleAvatar(
                    backgroundColor: const Color(0xFFFFFFFF),
                    radius: 50.0,
                    backgroundImage: AssetImage(
                      widget.image,
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    maxLines: 1,
                                    softWrap: true,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.desc,
                        style: const TextStyle(
                          color: Color(0xFF848484),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          overflow: TextOverflow.ellipsis,
                        ),
                        maxLines: 2,
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            )),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              flex: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    widget.date,
                    style: const TextStyle(
                        color: Color(0xFF848484),
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
