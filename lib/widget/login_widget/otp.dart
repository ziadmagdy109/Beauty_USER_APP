import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String currentPin = "";
  int _start = 60;
  Timer? _timer;

  void startTimer() {
    _start = 60;
    _timer?.cancel(); // لو فيه عداد شغال يبطلوا
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
        setState(() {});
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer(); // يبدأ العداد أوتوماتيكي لما الصفحة تتفتح
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        children: [
          PinCodeTextField(
            appContext: context,
            length: 6,
            keyboardType: TextInputType.number,
            animationType: AnimationType.fade,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(30),
              fieldHeight: 50,
              fieldWidth: 50,
              inactiveFillColor: Color(0xffd8d9d8),
              selectedFillColor: Color(0xffd8d9d8),
              activeFillColor: Colors.white,
              selectedColor: Color(0xffb12023),
              activeColor: Colors.grey,
              inactiveColor: Colors.grey,
            ),
            animationDuration: const Duration(milliseconds: 300),
            enableActiveFill: true,
            onChanged: (value) {
              setState(() {
                currentPin = value;
              });
            },
            onCompleted: (value) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم إدخال الكود: $value')));
            },
          ),
          const SizedBox(height: 20),
          _start > 0
              ? Text(
                  'يمكنك إعادة إرسال الكود بعد $_start ثانية',
                  style: const TextStyle(color: Colors.grey),
                )
              : TextButton(
                  onPressed: () {
                    startTimer();
                    // هنا تحط كود إعادة إرسال OTP
                  },
                  child: const Text('إعادة إرسال الكود'),
                ),
        ],
      ),
    );
  }
}
