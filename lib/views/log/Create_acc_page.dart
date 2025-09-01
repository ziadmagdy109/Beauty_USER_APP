import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Login_page.dart';
import 'package:service_car/widget/login_widget/MyIntlPhoneField.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_login.dart';
import 'package:service_car/widget/All_password_field/passwordField.dart';
import 'package:service_car/widget/login_widget/secondPasswordField.dart';
import 'package:service_car/widget/login_widget/textfield.dart';

class CreateAccPage extends StatelessWidget {
  const CreateAccPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff7f8fa),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20.h),
              Center(child: Image.asset('assets/image_login/create_acc.png')),
              Padding(
                padding: EdgeInsets.only(left: 240.w),
                child: Text(
                  'إنشاء حساب',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              SizedBox(height: 5.h),
              Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Image.asset('assets/image_login/hand.png'),
                    Text(
                      ' أهلا ,بك',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  children: [
                    SizedBox(height: 10.h),
                    MyTextField(
                      textLabel: 'اسم المستخدم',
                      textHint: 'ادخل اسم المستخدم',
                      icon: Icons.person_2_outlined,
                    ),
                    SizedBox(height: 10.h),
                    MyTextField(
                      textLabel: 'البريد الالكتروني',
                      textHint: 'ادخل البريد الالكتروني',
                      icon: Icons.email_outlined,
                    ),
                    SizedBox(height: 10.h),
                    MyIntlPhoneField(),
                    SizedBox(height: 10.h),
                    PasswordField(),
                    SizedBox(height: 10.h),
                    SecondPasswordField(),
                    SizedBox(height: 10.h),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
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
                  SizedBox(width: 10.w),
                ],
              ),
              SizedBox(height: 15.h),
              //
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: ButtomLogin(),
              ),
              //
              SizedBox(height: 15.h),
              //
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Text(
                      'تسجيل دخول',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: Color(0xffb12023),
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                  Text(
                    ' لدي حساب؟',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
