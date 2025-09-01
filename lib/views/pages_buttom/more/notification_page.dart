import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/more_widget/notification_widget.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'الاشعارات', heightAppBar: 60.h),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: Text(
                  'حديثة',
                  style: TextStyle(
                    color: Color(0xffB22023),
                    fontSize: 15.sp,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
              NotificationWidget(color: Color(0xffB22023)),
              NotificationWidget(color: Color(0xffB22023)),
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: Text(
                  'موخرا',
                  style: TextStyle(fontSize: 15.sp, fontFamily: 'Cairo'),
                ),
              ),
              NotificationWidget(color: Colors.grey),
              NotificationWidget(color: Colors.grey),
              NotificationWidget(color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
