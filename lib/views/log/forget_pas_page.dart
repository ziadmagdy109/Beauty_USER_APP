import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Create_acc_page.dart';
import 'package:service_car/views/log/verify_code_page.dart';
import 'package:service_car/widget/login_widget/MyIntlPhoneField.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_login.dart';

class ForgetPasPage extends StatelessWidget {
  const ForgetPasPage({super.key});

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
              SizedBox(height: 60.h),
              Image.asset('assets/image_login/Enter OTP-bro (1) 1.png'),
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsets.only(left: 150.w),
                child: Text(
                  'اعادة تعيين كلمة المرور',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 60.w),
                child: Text(
                  'من فضلك قم بادخال رقم هاتفك لارسال كود التحقق',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              //
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: MyIntlPhoneField(),
              ),
              SizedBox(height: 30.h),
              //
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => VerifyCodePage()),
                  );
                },
                child: ButtomLogin(),
              ),
              //
              SizedBox(height: 20.h),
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
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                        color: Color(0xffb12023),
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
    );
  }
}
