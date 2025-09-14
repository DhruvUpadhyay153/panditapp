import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';


class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int _secondsRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    _secondsRemaining = 60;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _resendOtp() {
    if (_secondsRemaining == 0) {
      _startCountdown();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Resent!")),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              SizedBox(height: 60.h),

              // 🔹 Illustration
              CircleAvatar(
                radius: 50.r,
                backgroundImage: const AssetImage('images/pandit.webp'),
              ),
              SizedBox(height: 20.h),

              // 🔹 Title
              Text(
                "OTP Verification",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                "Enter the 6-digit code sent to your phone",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.sp, color: Colors.grey),
              ),
              SizedBox(height: 40.h),

              // 🔹 OTP Input Fields
              Padding(
                padding: EdgeInsets.all(8.r),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: PinCodeTextField(

                    keyboardType: TextInputType.number,
                    pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        inactiveColor: Colors.black,
                        inactiveBorderWidth: 1,
                        selectedBorderWidth: 1,
                        activeBorderWidth: 1,
                        borderRadius: BorderRadius.circular(10)),
                    appContext: context,
                    length: 6,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return ' Enter Six Digit Code.';
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
              ),

              SizedBox(height: 30.h),

              // 🔹 Verify Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 15.h),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Verify",
                    style: TextStyle(fontSize: 18.sp, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // 🔹 Countdown Timer
              Text(
                _secondsRemaining > 0
                    ? "Resend OTP in $_secondsRemaining sec"
                    : "You can now resend OTP",
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 10.h),

              // 🔹 Resend Button
              GestureDetector(
                onTap: _secondsRemaining == 0 ? _resendOtp : null,
                child: Text(
                  "Didn’t receive OTP? Resend",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: _secondsRemaining == 0
                        ? Colors.deepOrange
                        : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
