import 'package:flutter/material.dart';

// ignore: unnecessary_import
import 'package:flutter/widgets.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';

// ignore: camel_case_types
class pdfItem extends StatefulWidget {
  final String dataImgType;
  final String name;
  final String capacity;
  final String downLink;

  const pdfItem({
    super.key,
    required this.dataImgType,
    required this.name,
    required this.capacity,
    required this.downLink,
  });
  @override
  // ignore: library_private_types_in_public_api
  _pdfItemState createState() => _pdfItemState();
}

// ignore: camel_case_types
class _pdfItemState extends State<pdfItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(51, 51, 51, 0.08),
            spreadRadius: 5,
            blurRadius: 25,
            offset: Offset(5, 5), // changes position of shadow
          ),
        ],
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                bottom: 15,
                left: 15,
                top: 15,
                right: 0,
              ),
              child: SvgPicture.asset(
                widget.dataImgType,
                width: 25,
                height: 49.5,
                fit: BoxFit.contain,
                alignment: AlignmentDirectional.center,
              ),
            ),
            Expanded(
              // ignore: avoid_unnecessary_containers
              child: Container(
                padding: const EdgeInsets.only(
                  top: 15,
                  left: 10,
                  bottom: 15,
                  right: 10,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    right: BorderSide(
                      color: Color(0xFFD9D9D9),
                    ),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.name,
                            style: const TextStyle(
                              color: Color(0xFF333333),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.capacity,
                            style: const TextStyle(
                              color: Color(0xFF333333),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              alignment: AlignmentDirectional.center,
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 15,
              ),
              child: IconButton(
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (context) =>
                  //         const PDFScreen(path: 'assets/pdf/1.pdf'),
                  //   ),
                  // );
                },
                icon: SvgPicture.asset(
                  'assets/images/icons/down.svg',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
