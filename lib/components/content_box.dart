import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';

class ContentBox extends StatefulWidget {
  final String image;
  final String date;
  final String title;
  final String desc;
  final bool link;
  final bool read;
  final String action;
  final String status;

  const ContentBox({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.date,
    this.link = false,
    this.action = '',
    this.status = '',
    this.read = true,
  });

  @override
  // ignore: library_private_types_in_public_api
  _ContentBoxState createState() => _ContentBoxState();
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

class _ContentBoxState extends State<ContentBox> {
  @override
  Widget build(BuildContext context) {
    return Slidable(
      // Specify a key if the Slidable is dismissible.
      key: const ValueKey(0),

      // The end action pane is the one at the right or the bottom side.
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.85,
        children: <Widget>[
          CustomSlidableAction(
            iconPath: 'assets/images/icons/14.svg',
            colorIcon: const Color(0xFF777E90),
            text: 'History',
            onTap: () => print('History'),
          ),
          CustomSlidableAction(
            iconPath: 'assets/images/icons/15.svg',
            colorIcon: const Color(0xFF777E90),
            text: 'Create Request',
            onTap: () => print('Create Request'),
          ),
          CustomSlidableAction(
            iconPath: 'assets/images/icons/16.svg',
            colorIcon: const Color(0xFF777E90),
            text: 'Share',
            onTap: () => print('Share'),
          ),
          CustomSlidableAction(
            iconPath: 'assets/images/icons/17.svg',
            colorIcon: const Color(0xFFD03131),
            text: 'Delete',
            onTap: () => print('Delete'),
          ),
        ],
      ),

      // The child of the Slidable is what the user sees when the
      // component is not dragged.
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
                          if (widget.action == 'To')
                            Flexible(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        const Text(
                                          'To:',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          maxLines: 1,
                                          softWrap: true,
                                        ),
                                        const SizedBox(width: 5),
                                        Expanded(
                                          child: Text(
                                            widget.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            // maxLines: 1,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  if (widget.status == 'Waiting')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFE0A64E),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Waiting',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Done')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF51B879),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Done',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Approved')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF61BB84),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Approved',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Request')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF8D53EC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Request',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Rejected')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFD03131),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Rejected',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Draft')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFB0B0B0),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Draft',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Requested')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF8D53EC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Requested',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Shared')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF539CEC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Shared',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          if (widget.action == 'From')
                            Flexible(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        const Text(
                                          'From:',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          maxLines: 1,
                                          softWrap: true,
                                        ),
                                        const SizedBox(width: 5),
                                        Expanded(
                                          child: Text(
                                            widget.title,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            // maxLines: 1,
                                            softWrap: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  if (widget.status == 'Waiting')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFE0A64E),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Waiting',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Done')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF51B879),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Done',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Approved')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF61BB84),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Approved',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Request')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF8D53EC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Request',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Rejected')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFD03131),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Rejected',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Draft')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFB0B0B0),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Draft',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Requested')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF8D53EC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Requested',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                  if (widget.status == 'Shared')
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 5),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFF539CEC),
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5))),
                                      child: const Text(
                                        'Shared',
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          if (widget.action == '')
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
                  const SizedBox(height: 30),
                  if (widget.link == true)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          // _showActionsPane = !_showActionsPane;
                          // if (_showActionsPane) {
                          //   _slidableController.openTo(1);
                          // } else {
                          //   _slidableController.close();
                          // }
                        });
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: const [
                          Text(
                            'Detail',
                            style: TextStyle(
                                color: Color(0xFFD03131),
                                fontSize: 12,
                                fontWeight: FontWeight.w600),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 12,
                            color: Color(0xFFD03131),
                          )
                        ],
                      ),
                    )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
