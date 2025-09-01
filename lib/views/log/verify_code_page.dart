import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Create_pas_page.dart';
import 'package:service_car/widget/login_widget/otp.dart';

class VerifyCodePage extends StatelessWidget {
  VerifyCodePage({super.key});
  final List<String> values = ["", "", "", "", "", "8"]; // ← القيم داخل الدوائر

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff7f8fa),
        appBar: AppBar(
          foregroundColor: Colors.black,
          backgroundColor: Color(0xfff7f8fa),
        ),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/image_login/Enter OTP-bro (1) 1.png'),
              SizedBox(height: 15.h),
              Padding(
                padding: const EdgeInsets.only(left: 230),
                child: Text(
                  'ادخل رمز التحقق',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              SizedBox(height: 1.h),
              Padding(
                padding: EdgeInsets.only(left: 78.w),
                child: Row(
                  children: [
                    Text(
                      '+99611111111',
                      style: TextStyle(
                        color: Color(0xffb12023),
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    Text(
                      ' لقد تم إرسال رمز التحقق إلي الرقم',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 1.h),
              OtpScreen(),
              SizedBox(height: 1.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  width: double.infinity,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreatePasPage(),
                        ),
                      );
                    },
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        color: Color(0xffb12023),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          'تاكيد',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
