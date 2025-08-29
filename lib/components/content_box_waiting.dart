import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
// ignore: unused_import
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modernlogintute/components/custom_slide_pane.dart';
import 'package:modernlogintute/screen/view_content.dart';
import 'package:modernlogintute/screen/view_history.dart';

class ContentBoxWaiting extends StatefulWidget {
  final String image;
  final String date;
  final String title;
  final String desc;
  final bool link;
  final bool read;
  final String status;

  const ContentBoxWaiting({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.date,
    this.link = false,
    this.status = '',
    this.read = true,
  });

  @override
  // ignore: library_private_types_in_public_api
  _ContentBoxWaitingState createState() => _ContentBoxWaitingState();
}

class _ContentBoxWaitingState extends State<ContentBoxWaiting> {
  @override
  Widget build(BuildContext contextPane) {
    return Slidable(
      // Specify a key if the Slidable is dismissible.
      key: Key(widget.title),
      groupTag: widget.title,
      // The end action pane is the one at the right or the bottom side.
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: widget.status == 'Waiting'
            ? 0.88
            : widget.status == 'Requested'
                ? 0.44
                : widget.status == 'Done'
                    ? 0.66
                    : widget.status == 'Rejected'
                        ? 0.22
                        : widget.status == 'Shared'
                            ? 0.22
                            : widget.status == 'Draft'
                                ? 0.22
                                : 0.88,
        children: [
          if (widget.status == 'Waiting') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('History');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const viewHistory(),
                  ),
                );
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/14.svg',
                colorIcon: Color(0xFF777E90),
                text: 'History',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Create Request');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/15.svg',
                colorIcon: Color(0xFF777E90),
                text: 'Create Request',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Share');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/16.svg',
                colorIcon: Color(0xFF777E90),
                text: 'Share',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Delete');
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
                                  margin: const EdgeInsets.only(top: 55),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(10),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 0,
                                        color: Color(0xFFD03131),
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
                                              'Delete Confirmation',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                                decoration: TextDecoration.none,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        width: double.maxFinite,
                                        height: 10,
                                      ),
                                      const Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'Are you sure you want to delete this document permanently?',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF848484),
                                                decoration: TextDecoration.none,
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
                                                        rootNavigator: true)
                                                    .pop();
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 15,
                                                  vertical: 15,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100),
                                                  border: Border.all(
                                                    color:
                                                        const Color(0xFFB4B4B4),
                                                  ),
                                                ),
                                                child: const Text(
                                                  'Cancel',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                // Navigator.of(context, rootNavigator: true)
                                                //     .pop();
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 15,
                                                  vertical: 15,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFD03131),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100),
                                                ),
                                                child: const Text(
                                                  'Delete',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w500,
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
                                  color: Color(0xFFD03131),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 24,
                                      offset: Offset(4, 8),
                                      color: Color.fromRGBO(255, 75, 75, 0.25),
                                    ),
                                  ],
                                ),
                                child: SvgPicture.asset(
                                  'assets/images/icons/17.svg',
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
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/17.svg',
                colorIcon: Color(0xFFD03131),
                text: 'Delete',
              ),
            ),
          ] else if (widget.status == 'Requested') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('History');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const viewHistory(),
                  ),
                );
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/14.svg',
                colorIcon: Color(0xFF777E90),
                text: 'History',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Reply Request');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/26.svg',
                colorIcon: Color(0xFF777E90),
                text: 'Reply Request',
              ),
            ),
          ] else if (widget.status == 'Rejected') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('History');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const viewHistory(),
                  ),
                );
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/14.svg',
                colorIcon: Color(0xFF777E90),
                text: 'History',
              ),
            ),
          ] else if (widget.status == 'Done') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('History');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const viewHistory(),
                  ),
                );
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/14.svg',
                colorIcon: Color(0xFF777E90),
                text: 'History',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Create Request');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/15.svg',
                colorIcon: Color(0xFF777E90),
                text: 'Create Request',
              ),
            ),
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Share');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/16.svg',
                colorIcon: Color(0xFF777E90),
                text: 'Share',
              ),
            ),
          ] else if (widget.status == 'Shared') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('History');
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const viewHistory(),
                  ),
                );
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/14.svg',
                colorIcon: Color(0xFF777E90),
                text: 'History',
              ),
            ),
          ] else if (widget.status == 'Draft') ...[
            CustomSlidableAction(
              autoClose: true,
              padding: const EdgeInsets.all(0),
              onPressed: (BuildContext context) {
                print('Delete');
              },
              child: const CustomSlidablePane(
                iconPath: 'assets/images/icons/17.svg',
                colorIcon: Color(0xFFD03131),
                text: 'Delete',
              ),
            ),
          ]
        ],
      ),

      // The child of the Slidable is what the user sees when the
      // component is not dragged.
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const viewContent(),
            ),
          );
          setState(() {
            print('View detail waiting');
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              color: widget.read
                  ? const Color(0xFFFFFFFF)
                  : const Color(0xFFD03131),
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
                                            maxLines: 1,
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
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          widget.desc,
                          style: const TextStyle(
                            color: Color(0xFF848484),
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            overflow: TextOverflow.ellipsis,
                          ),
                          maxLines: 1,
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
                    const SizedBox(height: 15),
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.arrow_back_ios,
                          size: 12,
                          color: Color(0xFFD03131),
                        )
                      ],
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
