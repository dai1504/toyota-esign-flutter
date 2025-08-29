import 'dart:convert';
// ignore: unused_import
import 'dart:io';

// ignore: unnecessary_import

// ignore: unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:file_picker/file_picker.dart';
import 'package:dotted_border/dotted_border.dart' as prefix;
// import 'package:modernlogintute/screen/file.dart';
import 'package:select_dialog/select_dialog.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class People {
  final int id;
  final String name;
  final String image;

  People({
    required this.id,
    required this.name,
    required this.image,
  });
}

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
class newDocument extends StatefulWidget {
  const newDocument({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _newDocumentState createState() => _newDocumentState();
}

// ignore: camel_case_types
class _newDocumentState extends State<newDocument>
    with SingleTickerProviderStateMixin {
  final _formKeyStep1 = GlobalKey<FormState>();
  final _formKeyStep2 = GlobalKey<FormState>();
  final _formKeyStep3 = GlobalKey<FormState>();

  // recording fieldInput
  String? inputtedValue;

  // you can add more fields if needed
  bool userInteracts() => inputtedValue != null;

  int activeStep = 0;

  int upperBound = 2;
  final PageController _pageController = PageController(initialPage: 0);

  final FocusNode _focusNode = FocusNode();
  // ignore: unused_field
  bool isFocusedTitle = false;
  bool isFocusedDesc = false;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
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

  // List<String> _selectedImages = [];

  final _multiSelectKey = GlobalKey<FormFieldState>();

  final String _image = 'assets/images/icons/upload.svg';
  late AnimationController loadingController;
  List<PlatformFile> files = [];

  var yourCallback;
  selectFile() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'png'],
    );

    if (result != null) {
      setState(() {
        files = result.files;
        // print(files);
      });
    }

    loadingController.forward();
  }

  final bool _btnEnabled = false;

  @override
  void initState() {
    loadingController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: const Color(0xFFD03131),
        appBar: AppBar(
          backgroundColor: const Color(0xFFD03131),
          toolbarHeight: 10,
          bottomOpacity: 0.0,
          elevation: 0.0,
        ),
        // ignore: avoid_unnecessary_containers
        body: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
            ),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(
                  right: 20,
                  top: 20,
                  bottom: 20,
                  left: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          color: const Color(0xFF333333),
                          iconSize: 22,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        const Text(
                          'Create a new document',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: Color(0xFF333333),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SvgPicture.asset(
                      'assets/images/icons/24.svg',
                      width: 18,
                      height: 18,
                      fit: BoxFit.contain,
                      color: const Color(0xFF333333),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(color: Colors.white),
                  child: Column(
                    children: [
                      EasyStepper(
                        activeStep: activeStep,
                        lineLength: 120,
                        lineSpace: 0,
                        defaultLineColor: const Color(0xFFD9D9D9),
                        finishedLineColor: const Color(0xFF51B879),
                        internalPadding: 0,
                        showLoadingAnimation: false,
                        stepRadius: 20,
                        showStepBorder: false,
                        // enableStepTapping: false,
                        lineDotRadius: 2,
                        finishedStepBackgroundColor: const Color(0xFF51B879),
                        alignment: AlignmentDirectional.center,
                        activeStepBackgroundColor: Colors.transparent,
                        unreachedStepBackgroundColor: Colors.transparent,
                        steps: [
                          EasyStep(
                            customStep: Container(
                              width: activeStep > 0 ? 32 : 20,
                              height: activeStep > 0 ? 32 : 20,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: activeStep > 0
                                    ? const Color(0xFF51B879)
                                    : Colors.white,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(100),
                                ),
                                border: Border.all(
                                  width: activeStep > 0 ? 0 : 6,
                                  color: activeStep >= 0
                                      ? const Color(0xFF51B879)
                                      : const Color(0xFFD9D9D9),
                                ),
                              ),
                              child: activeStep > 0
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                    )
                                  : Container(
                                      width: 14,
                                      height: 14,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                          EasyStep(
                            customStep: Container(
                              width: activeStep > 1 ? 32 : 20,
                              height: activeStep > 1 ? 32 : 20,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: activeStep > 1
                                    ? const Color(0xFF51B879)
                                    : Colors.white,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(100),
                                ),
                                border: Border.all(
                                  width: activeStep > 1 ? 0 : 6,
                                  color: activeStep >= 1
                                      ? const Color(0xFF51B879)
                                      : const Color(0xFFD9D9D9),
                                ),
                              ),
                              child: activeStep > 1
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                    )
                                  : Container(
                                      width: 14,
                                      height: 14,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                          EasyStep(
                            customStep: Container(
                              width: activeStep > 2 ? 32 : 20,
                              height: activeStep > 2 ? 32 : 20,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: activeStep > 2
                                    ? const Color(0xFF51B879)
                                    : Colors.white,
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(100),
                                ),
                                border: Border.all(
                                  width: activeStep > 2 ? 0 : 6,
                                  color: activeStep >= 2
                                      ? const Color(0xFF51B879)
                                      : const Color(0xFFD9D9D9),
                                ),
                              ),
                              child: activeStep > 2
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                    )
                                  : Container(
                                      width: 14,
                                      height: 14,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        ],
                        onStepReached: (index) =>
                            setState(() => activeStep = index),
                      ),
                      header(),
                      Expanded(
                        child: contentStep(),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        child: activeStep > 0
                            ? Row(
                                children: [
                                  Expanded(
                                    child: previousButton(),
                                  ),
                                  Expanded(
                                    child: nextButton(),
                                  ),
                                ],
                              )
                            : Row(
                                children: [
                                  Expanded(
                                    child: nextButton(),
                                  )
                                ],
                              ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Returns the next button.
  Widget nextButton() {
    if (activeStep == 0) {
      return Container(
        margin: const EdgeInsets.only(
          bottom: 40,
          left: 8,
          right: 8,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFFD03131),
            disabledForegroundColor:
                Color.fromARGB(255, 0, 0, 0).withOpacity(0.38),
            disabledBackgroundColor: Color.fromARGB(255, 0, 0, 0).withOpacity(
                0.12), //specify the button's disabled text, icon, and fill color
            shadowColor: const Color.fromRGBO(
                255, 75, 75, 0.25), //specify the button's elevation color
            elevation: 20.0, //buttons Material shadow
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ), //specify the button's text TextStyle
            padding: const EdgeInsets.only(
              top: 20.0,
              bottom: 20.0,
              right: 8.0,
              left: 8.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.0),
            ),
            enabledMouseCursor: MouseCursor.defer,
            disabledMouseCursor: MouseCursor.uncontrolled,

            tapTargetSize: MaterialTapTargetSize.padded,
            animationDuration: const Duration(
              milliseconds: 100,
            ),
            enableFeedback: true,
            alignment: Alignment.center,
          ),
          onPressed: !userInteracts() ||
                  _formKeyStep1.currentState == null ||
                  !_formKeyStep1.currentState!.validate()
              ? null
              : () {
                  activeStep++;
                  _pageController.animateToPage(
                    activeStep,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
          child: const Text(
            'Next Step',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    if (activeStep == 1) {
      return Container(
        margin: const EdgeInsets.only(
          bottom: 40,
          left: 8,
          right: 8,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: const Color(0xFFD03131),
            disabledForegroundColor:
                Color.fromARGB(255, 0, 0, 0).withOpacity(0.38),
            disabledBackgroundColor: Color.fromARGB(255, 0, 0, 0).withOpacity(
                0.12), //specify the button's disabled text, icon, and fill color
            shadowColor: const Color.fromRGBO(
                255, 75, 75, 0.25), //specify the button's elevation color
            elevation: 20.0, //buttons Material shadow
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ), //specify the button's text TextStyle
            padding: const EdgeInsets.only(
              top: 20.0,
              bottom: 20.0,
              right: 8.0,
              left: 8.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.0),
            ),
            enabledMouseCursor: MouseCursor.defer,
            disabledMouseCursor: MouseCursor.uncontrolled,

            tapTargetSize: MaterialTapTargetSize.padded,
            animationDuration: const Duration(
              milliseconds: 100,
            ),
            enableFeedback: true,
            alignment: Alignment.center,
          ),
          onPressed: files.isEmpty ||
                  (loadingController.value < 1) ||
                  _formKeyStep2.currentState == null ||
                  !_formKeyStep2.currentState!.validate()
              ? null
              : () {
                  activeStep++;
                  _pageController.animateToPage(
                    activeStep,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
          child: const Text(
            'Next Step',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }
    return Container(
      margin: const EdgeInsets.only(
        bottom: 40,
        left: 8,
        right: 8,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFFD03131),
          disabledForegroundColor:
              Color.fromARGB(255, 0, 0, 0).withOpacity(0.38),
          disabledBackgroundColor: Color.fromARGB(255, 0, 0, 0).withOpacity(
              0.12), //specify the button's disabled text, icon, and fill color
          shadowColor: const Color.fromRGBO(
              255, 75, 75, 0.25), //specify the button's elevation color
          elevation: 20.0, //buttons Material shadow
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ), //specify the button's text TextStyle
          padding: const EdgeInsets.only(
            top: 20.0,
            bottom: 20.0,
            right: 8.0,
            left: 8.0,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          enabledMouseCursor: MouseCursor.defer,
          disabledMouseCursor: MouseCursor.uncontrolled,

          tapTargetSize: MaterialTapTargetSize.padded,
          animationDuration: const Duration(
            milliseconds: 100,
          ),
          enableFeedback: true,
          alignment: Alignment.center,
        ),
        onPressed: !userInteracts() ||
                _formKeyStep1.currentState == null ||
                !_formKeyStep1.currentState!.validate()
            ? null
            : () {
                activeStep++;
                _pageController.animateToPage(
                  activeStep,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              },
        child: const Text(
          'Complete',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// Returns the previous button.
  Widget previousButton() {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 40,
        left: 8,
        right: 8,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: const Color(0xFFFFFFFF),
          disabledForegroundColor: Colors.orange.withOpacity(0.38),
          disabledBackgroundColor: Colors.orange.withOpacity(
              0.12), //specify the button's disabled text, icon, and fill color
          shadowColor: const Color.fromRGBO(
              255, 75, 75, 0), //specify the button's elevation color
          elevation: 0.0, //buttons Material shadow
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ), //specify the button's text TextStyle
          padding: const EdgeInsets.only(
            top: 20.0,
            bottom: 20.0,
            right: 8.0,
            left: 8.0,
          ),
          side: const BorderSide(
            width: 1,
            color: Color(0xFFB4B4B4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.0),
          ),
          enabledMouseCursor: MouseCursor.defer,
          disabledMouseCursor: MouseCursor.uncontrolled,

          tapTargetSize: MaterialTapTargetSize.padded,
          animationDuration: const Duration(
            milliseconds: 100,
          ),
          enableFeedback: true,
          alignment: Alignment.center,
        ),
        onPressed: () {
          // Increment activeStep, when the next button is tapped. However, check for upper bound.
          if (activeStep > 0) {
            setState(() {
              activeStep--;
              _pageController.animateToPage(
                activeStep,
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            });
          }
        },
        child: const Text(
          'Previous Step',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// Returns the header wrapping the header text.
  Widget header() {
    return Container(
      padding: const EdgeInsets.only(
        top: 0,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      // decoration: const BoxDecoration(
      //   border: Border(
      //     bottom: BorderSide(
      //       width: 1,
      //       color: Color(0xFFD9D9D9),
      //     ),
      //   ),
      // ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  headerText(),
                  style: const TextStyle(
                    color: Color(0xFF39BB6B),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  titleText(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  // Returns the header text based on the activeStep.
  String headerText() {
    switch (activeStep) {
      case 0:
        return 'Step 1';

      case 1:
        return 'Step 2';

      case 2:
        return 'Step 3';

      default:
        return 'Step 1';
    }
  }

  String titleText() {
    switch (activeStep) {
      case 0:
        return 'Add Signer';

      case 1:
        return 'Add Files';

      case 2:
        return 'Add Sign for Files';

      default:
        return 'Add Signer';
    }
  }

  void _submitForm() {
    // Reset the form
    // _formKey.currentState!.reset();
    setState(() {
      activeStep = 0;
    });
  }

  Widget contentStep() {
    return PageView(
      controller: _pageController,
      physics: const NeverScrollableScrollPhysics(),
      onPageChanged: (index) {
        setState(() {
          activeStep = index;
        });
      },
      children: [
        Form(
          key: _formKeyStep1,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 5,
                  bottom: 5,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      width: 1,
                      color: Color(0xFFD9D9D9),
                    ),
                    bottom: BorderSide(
                      width: 1,
                      color: Color(0xFFD9D9D9),
                    ),
                  ),
                ),
                child: Focus(
                  onFocusChange: (hasFocusTittle) {
                    setState(() {
                      isFocusedTitle = hasFocusTittle;
                      // ignore: unrelated_type_equality_checks
                      if (isFocusedTitle == true ||
                          _titleController.text.isNotEmpty) {
                        setState(() {
                          isFocusedTitle = true;
                        });
                        // ignore: unrelated_type_equality_checks
                      } else if (isFocusedTitle == false &&
                          _titleController.text.isEmpty) {
                        setState(() {
                          isFocusedTitle = false;
                        });
                      }
                    });
                  },
                  child: Row(
                    children: [
                      SizedBox(
                        width: 60,
                        child: Text(
                          'Title',
                          style: TextStyle(
                              color: isFocusedTitle
                                  ? const Color(0xFF51B879)
                                  : const Color(0xFF979797),
                              fontWeight: FontWeight.w600,
                              fontSize: 16),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: TextFormField(
                          controller: _titleController,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                          ),
                          validator: (value) {
                            if (inputtedValue != null &&
                                (value == null || value.isEmpty)) {
                              return 'Please enter title';
                            }
                            return null;
                          },
                          onChanged: (value) =>
                              setState(() => inputtedValue = value),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 5,
                  bottom: 5,
                ),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 1,
                      color: Color(0xFFD9D9D9),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 60,
                      child: Text(
                        'Signer',
                        style: TextStyle(
                            color: Color(0xFF979797),
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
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
                                                    color: Color(0xFF333333),
                                                    fontWeight:
                                                        FontWeight.w600),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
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
                                                    color: Color(0xFF7D7D7D),
                                                    fontWeight:
                                                        FontWeight.w400),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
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
                            itemBuilder: (context, item, bool isSelected) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                margin: const EdgeInsets.only(top: 10),
                                decoration: !isSelected
                                    ? BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: const Color(0xFFF3F3F3),
                                        border: Border.all(
                                          color: const Color(0xFFF3F3F3),
                                        ),
                                      )
                                    : BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: const Color(0xFFF3F3F3),
                                        border: Border.all(
                                          color: const Color(0xFFD03131),
                                        ),
                                      ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 40,
                                      height: 40,
                                      child: CircleAvatar(
                                        backgroundImage: item.image == null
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
                                                      color: Color(0xFF333333),
                                                      fontWeight:
                                                          FontWeight.w600),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                                      color: Color(0xFF333333),
                                                      fontWeight:
                                                          FontWeight.w400),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                                textAlign: TextAlign.right,
                                                style: const TextStyle(
                                                    color: Color(0xFFA6A6A6),
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w700),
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
                            onMultipleItemsChange: (List<UserModel> selected) {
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
                                  backgroundColor: const Color(0xFFD03131),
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
              Expanded(
                child: Container(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 20,
                    bottom: 5,
                  ),
                  child: Focus(
                    onFocusChange: (hasFocusDesc) {
                      setState(() {
                        isFocusedDesc = hasFocusDesc;
                        // ignore: unrelated_type_equality_checks
                        if (isFocusedDesc == true ||
                            _descController.text.isNotEmpty) {
                          setState(() {
                            isFocusedDesc = true;
                          });
                          // ignore: unrelated_type_equality_checks
                        } else if (isFocusedDesc == false &&
                            _descController.text.isEmpty) {
                          setState(() {
                            isFocusedDesc = false;
                          });
                        }
                      });
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: TextStyle(
                              color: isFocusedDesc
                                  ? const Color(0xFF51B879)
                                  : const Color(0xFF979797),
                              fontWeight: FontWeight.w600,
                              fontSize: 16),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        Expanded(
                          child: ListView(
                            children: [
                              TextFormField(
                                controller: _descController,
                                keyboardType: TextInputType.multiline,
                                textInputAction: TextInputAction.newline,
                                maxLines: null,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                ),
                                validator: (value) {
                                  if (inputtedValue != null &&
                                      (value == null || value.isEmpty)) {
                                    return 'Please enter some text';
                                  }
                                  return null;
                                },
                                onChanged: (value) =>
                                    setState(() => inputtedValue = value),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        Form(
          key: _formKeyStep2,
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                GestureDetector(
                  onTap: selectFile,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 20.0),
                    child: prefix.DottedBorder(
                      borderType: prefix.BorderType.RRect,
                      radius: const Radius.circular(10),
                      dashPattern: const [10, 0],
                      strokeCap: StrokeCap.round,
                      color: const Color(0xFFD9D9D9),
                      child: Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 20,
                        ),
                        padding: const EdgeInsets.all(10),
                        width: double.infinity,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/images/icons/upload.svg',
                              fit: BoxFit.contain,
                              width: 80,
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            const Text(
                              'Browse file to upload',
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xFF979797),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // ignore: unnecessary_null_comparison
                ListView.builder(
                  scrollDirection: Axis.vertical,
                  shrinkWrap: true,
                  itemCount: files.length,
                  itemBuilder: (context, index) {
                    final file = files[index];
                    return Container(
                      margin: const EdgeInsets.only(
                          bottom: 20, left: 20, right: 20),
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
                                'assets/images/icons/pdf.svg',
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            file.name,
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
                                            loadingController.value == 1
                                                ? '${(file.size / 1024).ceil()} KB'
                                                : '${(loadingController.value.toDouble() * 100).toStringAsFixed(2)} %',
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
                                    const SizedBox(
                                      height: 6,
                                    ),
                                    Container(
                                      height: 2,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        // color: Colors.blue.shade50,
                                      ),
                                      child: LinearProgressIndicator(
                                        value: loadingController.value,
                                        color: loadingController.value == 1
                                            ? const Color(0xFF51B879)
                                            : const Color(0xFFE0A64E),
                                        backgroundColor:
                                            const Color(0xFFD9D9D9),
                                      ),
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
                                  setState(() {
                                    files.removeAt(index);
                                  });
                                },
                                icon: SvgPicture.asset(
                                  'assets/images/icons/delete.svg',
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
                  },
                ),
              ],
            ),
          ),
        ),
        SingleChildScrollView(
          child: Column(
            children: <Widget>[
              // ignore: unnecessary_null_comparison
              ListView.builder(
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemCount: files.length,
                itemBuilder: (context, index) {
                  final file = files[index];
                  return Container(
                    margin:
                        const EdgeInsets.only(bottom: 20, left: 20, right: 20),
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
                              'assets/images/icons/pdf.svg',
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          file.name,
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
                                          loadingController.value == 1
                                              ? '${(file.size / 1024).ceil()} KB'
                                              : '${(loadingController.value.toDouble() * 100).toStringAsFixed(2)} %',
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
                              onPressed: () {},
                              icon: SvgPicture.asset(
                                'assets/images/icons/sign.svg',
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
                },
              ),
            ],
          ),
        ),
        // Column(
        //   children: [
        //     const SizedBox(
        //       height: 15,
        //     ),
        //     Expanded(
        //       child: ListView.builder(
        //         itemCount: _files.length,
        //         itemBuilder: (context, index) => Container(
        //           margin:
        //               const EdgeInsets.only(bottom: 20, left: 20, right: 20),
        //           decoration: const BoxDecoration(
        //             color: Colors.white,
        //             boxShadow: [
        //               BoxShadow(
        //                 color: Color.fromRGBO(51, 51, 51, 0.08),
        //                 spreadRadius: 5,
        //                 blurRadius: 25,
        //                 offset: Offset(5, 5), // changes position of shadow
        //               ),
        //             ],
        //             borderRadius: BorderRadius.all(
        //               Radius.circular(10),
        //             ),
        //           ),
        //           child: IntrinsicHeight(
        //             child: Row(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 Padding(
        //                   padding: const EdgeInsets.only(
        //                     bottom: 15,
        //                     left: 15,
        //                     top: 15,
        //                     right: 0,
        //                   ),
        //                   child: SvgPicture.asset(
        //                     'assets/images/icons/pdf.svg',
        //                     width: 25,
        //                     height: 49.5,
        //                     fit: BoxFit.contain,
        //                     alignment: AlignmentDirectional.center,
        //                   ),
        //                 ),
        //                 Expanded(
        //                   // ignore: avoid_unnecessary_containers
        //                   child: Container(
        //                     padding: const EdgeInsets.only(
        //                       top: 15,
        //                       left: 10,
        //                       bottom: 15,
        //                       right: 10,
        //                     ),
        //                     decoration: const BoxDecoration(
        //                       border: Border(
        //                         right: BorderSide(
        //                           color: Color(0xFFD9D9D9),
        //                         ),
        //                       ),
        //                     ),
        //                     child: Column(
        //                       crossAxisAlignment: CrossAxisAlignment.start,
        //                       children: [
        //                         Row(
        //                           children: [
        //                             Expanded(
        //                               child: Text(
        //                                 _fileName[index].path,
        //                                 style: const TextStyle(
        //                                   color: Color(0xFF333333),
        //                                   fontSize: 14,
        //                                   fontWeight: FontWeight.w600,
        //                                 ),
        //                               ),
        //                             )
        //                           ],
        //                         ),
        //                         const SizedBox(
        //                           height: 3,
        //                         ),
        //                         Row(
        //                           children: const [
        //                             Expanded(
        //                               child: Text(
        //                                 '6 MB',
        //                                 style: TextStyle(
        //                                   color: Color(0xFF333333),
        //                                   fontSize: 14,
        //                                   fontWeight: FontWeight.w400,
        //                                   height: 1.5,
        //                                 ),
        //                               ),
        //                             )
        //                           ],
        //                         ),
        //                       ],
        //                     ),
        //                   ),
        //                 ),
        //                 Container(
        //                   alignment: AlignmentDirectional.center,
        //                   padding: const EdgeInsets.symmetric(
        //                     horizontal: 10,
        //                     vertical: 15,
        //                   ),
        //                   child: IconButton(
        //                     onPressed: () {},
        //                     icon: SvgPicture.asset(
        //                       'assets/images/icons/sign.svg',
        //                       width: 24,
        //                       height: 24,
        //                       fit: BoxFit.contain,
        //                     ),
        //                   ),
        //                 ),
        //               ],
        //             ),
        //           ),
        //         ),
        //       ),
        //     ),
        //   ],
        // )
      ],
    );
  }
}

class ImageData {
  final int id;
  final String name;
  final String imagePath;

  ImageData({required this.id, required this.name, required this.imagePath});

  @override
  bool operator ==(o) => o is ImageData && o.id == id;

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ imagePath.hashCode;

  @override
  String toString() => name;
}

class ImageChip extends StatelessWidget {
  final String imagePath;
  final VoidCallback? onDeleted;

  const ImageChip({super.key, required this.imagePath, this.onDeleted});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Image.asset(
        imagePath,
        width: 32,
        height: 32,
        fit: BoxFit.cover,
      ),
      deleteIcon: const Icon(Icons.cancel),
      onDeleted: onDeleted,
    );
  }
}
