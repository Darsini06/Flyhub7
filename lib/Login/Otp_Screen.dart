import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../CommonClass/ApiClass.dart';
import '../CommonClass/Utils.dart';
import '../HomeScreen/Dynamichome.dart';

class OtpScreen extends StatefulWidget {
  final Map<String, dynamic> logindata;

  const OtpScreen({super.key, required this.logindata});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int _secondsRemaining = 30;
  Timer? _timer;
  late SharedPreferences pref;
  bool isLoading = false;
  bool isInternet = true;
  final ApiClass _apiClass = ApiClass();

  var mobile_number = "";

  final defaultPinTheme = PinTheme(
    width: 50,
    height: 50,
    textStyle: const TextStyle(
      fontSize: 20,
      color: Colors.white,
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.grey),
      borderRadius: BorderRadius.circular(8),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 9),
  );

  late PinTheme focusedPinTheme;
  late PinTheme submittedPinTheme;

  final TextEditingController _pinController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _startTimer();
    _getMobileNumberAndSendOtp(); // Call OTP send on load
    _initializePinThemes();
  }

  Future<void> _getMobileNumberAndSendOtp() async {
    pref = await SharedPreferences.getInstance();
    mobile_number = pref.getString("mobile_number") ?? "";
    setState(() {});

    bool isOtpSentBefore = pref.getBool("OTP_sent") ?? false;

    if (!isOtpSentBefore && mobile_number.isNotEmpty) {
      if (await Utils.checkInternetConnection()) {
        await _apiClass.getOtp(mobile_number);
        pref.setBool("OTP_sent", true); // Mark OTP sent
      } else {
        Utils.bottomToast(context, "Check Your Internet Connection");
      }
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsRemaining = 30;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        _timer?.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  void _initializePinThemes() {
    focusedPinTheme = defaultPinTheme.copyWith(
      textStyle: const TextStyle(
        fontSize: 20,
        color: Colors.black,
        fontWeight: FontWeight.w600,
      ),
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    submittedPinTheme = defaultPinTheme.copyWith(
      textStyle: const TextStyle(
        fontSize: 20,
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/otp_screen_img.png',
                        width: double.infinity,
                      ),

                      SizedBox(height: h * 0.03),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                '${widget.logindata['verify_page']['title1']}',
                                style: GoogleFonts.lexend(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            SizedBox(height: h * 0.005),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Flexible(
                                  child: RichText(
                                    text: TextSpan(
                                      text: '${widget.logindata['verify_page']['title2']} ',
                                      style: GoogleFonts.lexend(
                                        color: Colors.black87,
                                        fontSize: w * 0.035,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: mobile_number,
                                          style: GoogleFonts.lexend(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            fontSize: w * 0.038,
                                          ),
                                        ),
                                      ],
                                    ),
                                    overflow: TextOverflow.visible,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.only(top: 2.0),
                                    child: Icon(Icons.edit, size: 18),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: h * 0.03),

                            Pinput(
                              length: 4,
                              controller: _pinController,
                              defaultPinTheme: defaultPinTheme,
                              focusedPinTheme: focusedPinTheme,
                              submittedPinTheme: submittedPinTheme,
                              showCursor: true,
                              cursor: Container(
                                width: 2,
                                height: 24,
                                color: Colors.black,
                              ),
                              isCursorAnimationEnabled: false,
                              autofocus: true,
                              obscureText: false,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                            ),

                            SizedBox(height: h * 0.06),

                            SizedBox(
                              width: w * 0.8,
                              height: h * 0.065,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (_pinController.text.isEmpty) {
                                    Utils.bottomToast(context, "Please enter OTP");
                                    return;
                                  }

                                  if (await Utils.checkInternetConnection()) {
                                    setState(() {
                                      isLoading = true;
                                    });

                                    var response = await _apiClass.verifyOTP(
                                      _pinController.text,
                                    );

                                    setState(() {
                                      isLoading = false;
                                    });

                                    if (response["status"] == "success") {
                                      pref.setBool("OTP_completed", true);

                                      // Reset OTP_sent for next login
                                      pref.setBool("OTP_sent", false);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              Dynamichome(selectedIndex: 0),
                                        ),
                                      );
                                      Utils.bottomToast(
                                        context,
                                        "${widget.logindata['verify_page']['otp_success']}",
                                      );
                                    } else {
                                      Utils.bottomToast(
                                        context,
                                        "${widget.logindata['verify_page']['otp_error']}",
                                      );
                                    }
                                  } else {
                                    Utils.bottomToast(
                                      context,
                                      "Check Your Internet Connection",
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF7049EC),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: isLoading
                                    ? Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${widget.logindata['verify_page']['button_name']}',
                                      style: GoogleFonts.lexend(
                                        fontSize: 18,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2.5,
                                      ),
                                    ),
                                  ],
                                )
                                    : Text(
                                  '${widget.logindata['verify_page']['button_name']}',
                                  style: GoogleFonts.lexend(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: h * 0.02),

                            InkWell(
                              onTap: _secondsRemaining == 0
                                  ? () async {
                                if (await Utils.checkInternetConnection()) {
                                  _startTimer();
                                  await _apiClass.getOtp(mobile_number);
                                } else {
                                  Utils.bottomToast(
                                    context,
                                    "Check Your Internet Connection",
                                  );
                                }
                              }
                                  : null,
                              child: Text.rich(
                                TextSpan(
                                  text: 'Resend OTP ',
                                  style: GoogleFonts.lexend(
                                    color: _secondsRemaining > 0
                                        ? Colors.black38
                                        : Colors.black,
                                    fontSize: w * 0.04,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  children: _secondsRemaining > 0
                                      ? [
                                    TextSpan(
                                      text: 'after ',
                                      style: GoogleFonts.lexend(
                                        color: Colors.black38,
                                        fontSize: w * 0.035,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                      '${_secondsRemaining.toString()} sec',
                                      style: GoogleFonts.lexend(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: w * 0.035,
                                      ),
                                    ),
                                  ]
                                      : [],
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
          },
        ),
      ),
    );
  }
}
