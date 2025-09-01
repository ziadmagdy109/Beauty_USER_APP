import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/booking_widget/rate_widget.dart';

class RatePage extends StatelessWidget {
  const RatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'تقييم الطلب', heightAppBar: 90),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: EdgeInsets.only(right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 40.h),
                Text(
                  'كيف كانت تجربتك مع اخر طلب؟',
                  style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'fd9da3bطلب رقم : 67',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 15.h),
                Divider(thickness: 2),
                Text(
                  'قيم الطلب',
                  style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                RateWidget(),
                Divider(thickness: 2),
                Text(
                  'قيم الموظف',
                  style: TextStyle(
                    fontSize: 19.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                RateWidget(),
                SizedBox(height: 20.h),

                ///
                Container(
                  height: 105.h,
                  width: 340.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey, width: 1),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ), // padding داخلي للنص
                  child: const TextField(
                    textDirection: TextDirection.rtl, // ✅ بداية النص من اليمين
                    maxLines: null, // يسمح بعدة أسطر
                    decoration: InputDecoration(
                      border: InputBorder.none, // نحذف البوردر الافتراضي
                      hintText: "اكتب هنا...", // نص إرشادي
                      hintTextDirection: TextDirection.rtl,
                    ),
                  ),
                ),
                ////
                SizedBox(height: 70.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: SizedBox(
                    width: double.infinity,
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: Color(0xffb12023),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          'إرسال',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
