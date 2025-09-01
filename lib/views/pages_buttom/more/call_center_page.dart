import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';

class CallCenterPage extends StatelessWidget {
  const CallCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'مركز الدعم', heightAppBar: 60.h),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Image.asset('assets/image_more/OBJECTS.png'),
              SizedBox(height: 30.h),
              Text(
                'عبر البريد الالكتروني',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'يمكنك إرسال بريد الكتروني الينا عبر',
                style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
              ),
              SizedBox(height: 5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email_outlined),
                  Text(
                    'Ahmed@gmail.com',
                    style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
                  ),
                ],
              ),
              SizedBox(height: 5.h),
              Text(
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                'عادة ما يرسل لك فريق الدعم اى ملاحظات فى \n غضون ساعتين',
                style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
              ),
              SizedBox(height: 25.h),
              Text(
                'عبر الهاتف',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'اتصل بخدمة العملاء',
                style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
              ),
              SizedBox(height: 5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.call_outlined),
                  Text(
                    '+99611111111',
                    style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                'تحدث مع مسئول دعم العملاء فى اى وقت',
                style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
              ),
              SizedBox(height: 70.h),
              //
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 50.h,
                    width: 140.w,
                    decoration: BoxDecoration(
                      color: Color(0xffb12023),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        'بريد الكتروني',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 50.h,
                    width: 140.w,
                    decoration: BoxDecoration(
                      color: Color(0xffb12023),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        'الهاتف',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.sp,
                        ),
                      ),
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
