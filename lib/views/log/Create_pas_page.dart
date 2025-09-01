import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Login_page.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_login.dart';
import 'package:service_car/widget/All_password_field/passwordField.dart';
import 'package:service_car/widget/login_widget/secondPasswordField.dart';

class CreatePasPage extends StatelessWidget {
  const CreatePasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff7f8fa),
        appBar: AppBar(
          foregroundColor: Colors.black,
          backgroundColor: Color(0xfff7f8fa),
        ),
        //
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40.h),
                Image.asset('assets/image_login/Enter OTP-bro (1) 1.png'),
                SizedBox(height: 10.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'كلمة مرور جديدة',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    Text(
                      'قم بأدخال كلمة مرور جديدة',
                      style: TextStyle(fontSize: 13.sp, fontFamily: 'Cairo'),
                    ),
                    SizedBox(height: 10.h),
                    PasswordField(),
                    SizedBox(height: 7.h),
                    SecondPasswordField(),
                  ],
                ),
                SizedBox(height: 20.h),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: ButtomLogin(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
