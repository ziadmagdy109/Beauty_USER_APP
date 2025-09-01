import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/textfield_service_widget.dart';

class SortWidgetPage extends StatelessWidget {
  const SortWidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'تصفية مراكز الخدمة', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Text(
                    ':تصفية حسب',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
                SizedBox(height: 10.h),
                TextfieldServiceWidget(hinttext: 'الخدمة'),
                SizedBox(height: 10.h),
                TextfieldServiceWidget(hinttext: 'اسم المركز'),
                //
                SizedBox(height: 20.h),
                /////
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 80),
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
                          'تطبيق الفلتر',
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
                SizedBox(height: 5.h),
                Center(
                  child: Text(
                    'اعادة تعيين',
                    style: TextStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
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
