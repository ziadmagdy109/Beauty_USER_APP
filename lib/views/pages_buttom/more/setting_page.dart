import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/more/edit_profile_page.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/more_widget/container_widget.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'الاعدادات', heightAppBar: 60.h),
        body: Column(
          children: [
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EditProfilePage()),
                );
              },
              child: ContainerWidget(
                width1: 8.w,
                width2: 100.w,
                text: 'تعديل الملف الشخصي',
                icon1: Icons.person_2_outlined,
                icon2: Icons.arrow_back_ios,
              ),
            ),
            SizedBox(height: 15.h),
            //
            Center(
              child: Container(
                height: 44.h,
                width: 344.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 6.w),
                    Icon(
                      Icons.toggle_off_outlined,
                      size: 45.sp,
                      color: Color(0xffB22023),
                    ),
                    SizedBox(width: 175.w),
                    Text(
                      'الاشعارات',
                      style: TextStyle(fontSize: 18.sp, fontFamily: 'Cairo'),
                    ),
                    Icon(
                      Icons.notifications_active_outlined,
                      size: 35.sp,
                      color: Color(0xffB22023),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15.h),
            //
            Center(
              child: Container(
                height: 44.h,
                width: 344.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 8.w),
                    Icon(Icons.arrow_back_ios, size: 25.sp),
                    SizedBox(width: 165.w),
                    Text(
                      'إعدادات اللغة',
                      style: TextStyle(fontSize: 18.sp, fontFamily: 'Cairo'),
                    ),
                    Icon(Icons.public, size: 35.sp, color: Color(0xffB22023)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
