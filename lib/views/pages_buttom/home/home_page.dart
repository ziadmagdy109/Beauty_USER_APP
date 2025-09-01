import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/home_widget/buttom_Book_now.dart';
import 'package:service_car/widget/home_widget/itemOne.dart';
import 'package:service_car/widget/home_widget/itemTow.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        //
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(65),
          child: Container(
            color: Color(0xfff6f8fb), // لون ثابت تمامًا
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.only(top: 20),
                child: Row(
                  children: [
                    SizedBox(width: 20.w),
                    Image.asset('assets/notification.png'),
                    SizedBox(width: 20.w),
                    SizedBox(
                      height: 38.h,
                      width: 284.w,
                      child: Directionality(
                        textDirection: TextDirection.rtl,
                        child: TextField(
                          cursorColor: Colors.black,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 10.h,
                            ),
                            filled: true,
                            fillColor: Color(0xffeeeeef),
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffeeeeef)),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffeeeeef)),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            prefixIcon: Icon(Icons.search, size: 27.sp),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        ///////////////
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 10.h),
              //
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Text(
                      'الخدمات',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 20.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Itemone(
                        image:
                            'assets/image_home/fighter-jet-svgrepo-com 1.png',
                        text: 'PDR مراكز',
                      ),
                      Itemone(
                        image: 'assets/image_home/Vector.png',
                        text: 'الفحص',
                      ),
                      Itemone(
                        image: 'assets/image_home/Vector-1.png',
                        text: 'البطاريات',
                      ),
                      Itemone(
                        image: 'assets/image_home/wheel 1.png',
                        text: 'الإطارات',
                      ),
                    ],
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Itemone(
                        image: 'assets/image_home/Group-1.png',
                        text: 'مغاسل السيارات',
                      ),
                      Itemone(
                        image: 'assets/image_home/Vector-2.png',
                        text: 'المساعدة علي الطريق',
                      ),
                      Itemone(
                        image: 'assets/image_home/Clip path group.png',
                        text: 'التقدير  والحماية',
                      ),
                      Itemone(
                        image: 'assets/image_home/Group.png',
                        text: 'وكلات السيارات ',
                      ),
                    ],
                  ),
                ],
              ),
              //
              SizedBox(height: 2.h),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Text(
                      'باقات حصرية لك',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //
                      Container(
                        height: 115.h,
                        width: 170.w,
                        decoration: BoxDecoration(
                          color: Color(0xffD9B48A),
                          borderRadius: BorderRadius.circular(20.sp),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'خصم % 25',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            Text(
                              'باقات الغسيل الكامل ',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            SizedBox(height: 2.h),
                            ButtomBookNow(),
                          ],
                        ),
                      ),
                      //
                      Container(
                        height: 115.h,
                        width: 170.w,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/image_home/52 1.png'),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(20.sp),
                        ),
                      ),
                      //
                    ],
                  ),
                ],
              ),
              //
              SizedBox(height: 2.h),
              //
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Text(
                      'الاقرب اليك',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                  Itemtow(
                    image:
                        'assets/image_home/3d-cartoon-scene-depicting-variety-people-multitasking 1.png',
                    text: 'مركز الصيانه السريع',
                  ),
                  SizedBox(height: 8.h),
                  Itemtow(
                    image:
                        'assets/image_home/auto-repairman-talking-phone-while-using-laptop-workshop 1.png',
                    text: 'المركز المتخصص',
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
