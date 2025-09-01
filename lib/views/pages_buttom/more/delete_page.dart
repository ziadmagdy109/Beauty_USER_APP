import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Login_page.dart';
import 'package:service_car/views/pages_buttom/more/more_page.dart';
import 'package:service_car/widget/All_password_field/passwordField.dart';

class DeletePage extends StatelessWidget {
  const DeletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 40.h),
              Text(
                'حذف الحساب',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20.h),
              Image.asset(
                'assets/image_more/remove.png',
                height: 140.h,
                width: 140.w,
              ),
              SizedBox(height: 10.h),
              Text(
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                'إذا كنت بحاجة إلى حذف الحساب الخاصة بك، يرجى\n إدخال كلمة المرور الخاصة بك.',
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: PasswordField(),
              ),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.only(right: 200.w),
                child: Text(
                  'نسيت كلمة المرور؟',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: 'Cairo',
                    color: Color(0xffb12023),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 30.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Container(
                      height: 50.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                        color: Color(0xffF6E4E8),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          'حذف الحساب',
                          style: TextStyle(
                            color: Color(0xffD00416),
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ),
                  ),
                  //
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(
                        context,
                        MaterialPageRoute(builder: (context) => MorePage()),
                      );
                    },
                    child: Container(
                      height: 50.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                        color: Color(0xffB22023),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          'تراجع',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              //
            ],
          ),
        ),
      ),
    );
  }
}
