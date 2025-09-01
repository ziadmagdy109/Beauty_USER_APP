import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Create_acc_page.dart';
import 'package:service_car/views/log/forget_pas_page.dart';
import 'package:service_car/widget/home_widget/buttom_bar.dart';
import 'package:service_car/widget/All_password_field/passwordField.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_login.dart';
import 'package:service_car/widget/login_widget/MyIntlPhoneField.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff7f8fa),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                SizedBox(height: 50.h),
                Center(child: Image.asset('assets/image_login/log_in.png')),
                SizedBox(height: 15.h),
                //
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.only(right: 10.w),
                    child: Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w900,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Image.asset('assets/image_login/hand.png'),
                      SizedBox(width: 5.w),
                      Text(
                        'أهلا , مرحبا بعودتك',
                        style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                //
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    children: [
                      SizedBox(height: 10.h),
                      MyIntlPhoneField(),
                      SizedBox(height: 10.h),
                      PasswordField(),
                      SizedBox(height: 15.h),
                    ],
                  ),
                ),
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 8.w),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgetPasPage(),
                          ),
                        );
                      },
                      child: Text(
                        'نسيت كلمة السر؟',
                        style: TextStyle(
                          color: Color(0xffb12023),
                          fontWeight: FontWeight.bold,
                          fontSize: 13.sp,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    SizedBox(width: 35.w),
                    Text(
                      'موافقة علي الشروط والاحكام',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(Icons.verified),
                  ],
                ),
                SizedBox(height: 35.sp),
                //
                GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => ButtomBar()),
                      (route) => false,
                    );
                  },
                  child: ButtomLogin(),
                ),
                //
                SizedBox(height: 20.sp),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CreateAccPage(),
                          ),
                        );
                      },
                      child: Text(
                        'إنشاء حساب',
                        style: TextStyle(
                          color: Color(0xffb12023),
                          fontWeight: FontWeight.bold,
                          fontSize: 15.sp,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                    Text(
                      ' ليس لدي حساب؟',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
