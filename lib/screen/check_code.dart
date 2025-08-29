import 'dart:async';

import 'package:flutter/material.dart';
import 'package:modernlogintute/components/my_button.dart';
// ignore: unnecessary_import
import 'package:flutter/services.dart';
import 'package:modernlogintute/screen/dashboard.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:quiver/async.dart';

class CheckCode extends StatefulWidget {
  final String? phoneNumber;

  const CheckCode({
    super.key,
    this.phoneNumber,
  });

  @override
  State<CheckCode> createState() => _CheckCodeState();
}

class _CheckCodeState extends State<CheckCode> {
  // text editing controllers
  final formKey = GlobalKey<FormState>();
  TextEditingController textEditingController = TextEditingController();
  StreamController<ErrorAnimationType>? errorController;

  bool hasError = false;
  String currentText = "";
  bool _isDisable = true;

  final int _start = 60;
  int _current = 60;

  void startTimer() {
    CountdownTimer countDownTimer = CountdownTimer(
      Duration(seconds: _start),
      const Duration(seconds: 1),
    );

    var sub = countDownTimer.listen(null);
    sub.onData((duration) {
      setState(() {
        _current = _start - duration.elapsed.inSeconds;
      });
    });

    sub.onDone(() {
      print("Done");
      sub.cancel();
      setState(() {
        _isDisable = false;
      });
    });
  }

  @override
  void initState() {
    errorController = StreamController<ErrorAnimationType>();
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    errorController!.close();
    super.dispose();
  }

  // snackBar Widget
  snackBar(String? message) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message!),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // title: const Text('SnackBar Demo'),
        backgroundColor: const Color(0xFFD03131),
        toolbarHeight: 0,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                AppBar(
                  backgroundColor: Colors.white,
                  automaticallyImplyLeading: false,
                  elevation: 0,
                  title: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF333333),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // username textfield
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(
                            child: Text(
                              'Enter your Verification code',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w500,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: const [
                          Expanded(
                            child: Text(
                              'We have sent the OTP verification code to your email address. Check your email and enter the code below.',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w300,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Form(
                  key: formKey,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 20),
                      child: PinCodeTextField(
                        appContext: context,
                        textStyle: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                        pastedTextStyle: TextStyle(
                          color: Colors.green.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                        length: 6,
                        obscureText: false,

                        blinkWhenObscuring: true,
                        animationType: AnimationType.fade,
                        // validator: (v) {
                        //   if (v!.length < 3) {
                        //     return "I'm from validator";
                        //   } else {
                        //     return null;
                        //   }
                        // },
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(16),
                          borderWidth: 1,
                          activeColor: const Color.fromARGB(255, 2, 138, 31),
                          inactiveColor: const Color(0xFFD9D9D9),
                          fieldHeight: 70,
                          fieldWidth: 50,
                          activeFillColor: Colors.white,
                          inactiveFillColor: Colors.white,
                          selectedFillColor:
                              const Color(0xFFD03131).withOpacity(0.08),
                          selectedColor: const Color(0xFFD03131),
                        ),
                        cursorColor: Colors.black,
                        animationDuration: const Duration(milliseconds: 300),
                        enableActiveFill: true,
                        errorAnimationController: errorController,
                        controller: textEditingController,
                        keyboardType: TextInputType.number,

                        onCompleted: (v) {
                          debugPrint("Completed");
                        },
                        // onTap: () {
                        //   print("Pressed");
                        // },
                        onChanged: (value) {
                          debugPrint(value);
                          setState(() {
                            currentText = value;
                          });
                        },
                        beforeTextPaste: (text) {
                          debugPrint("Allowing to paste $text");
                          //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                          //but you can show anything you want here, like your pop up saying wrong paste format or etc
                          return true;
                        },
                      )),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Text(
                    hasError ? "*Please fill up all the cells properly" : "",
                    style: const TextStyle(
                      color: Color(0xFFD03131),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Didn't receive email? ",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        _isDisable ? null : snackBar("OTP resend!!");
                      },
                      child: Text(
                        "RESEND",
                        style: TextStyle(
                          color: _isDisable
                              ? const Color(0xFFD9D9D9)
                              : const Color(0xFFD03131),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    )
                  ],
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 18.0,
                      color: Color(0xFF333333),
                      fontWeight: FontWeight.w600,
                      height: 1.1,
                    ),
                    children: <TextSpan>[
                      const TextSpan(text: 'You can resend code in '),
                      TextSpan(
                        text: '$_current',
                        style: const TextStyle(
                          color: Colors.red,
                        ),
                      ),
                      const TextSpan(text: ' s'),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
            // sign in button
            MyButton(
              text: 'Submit',
              isEnabled: true,
              onPressed: () {
                formKey.currentState!.validate();
                // conditions for validating
                if (currentText.length != 6 || currentText != "123456") {
                  errorController!.add(ErrorAnimationType
                      .shake); // Triggering error shake animation
                  setState(() => hasError = true);
                } else {
                  setState(
                    () {
                      hasError = false;
                      snackBar("OTP Verified!!");
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const UserDashboard()),
                      );
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
