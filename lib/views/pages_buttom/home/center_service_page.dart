import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/home_widget/row_center_service.dart';
import 'package:service_car/widget/search_area_appbar.dart';

class CenterServicePage extends StatelessWidget {
  const CenterServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'مراكز الخدمة', heightAppBar: 80.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SearchAreaAppbar(),
              SizedBox(height: 15.h),
              ////////
              Column(
                children: [
                  RowCenterService(),
                  SizedBox(height: 8.h),
                  RowCenterService(),
                  SizedBox(height: 8.h),
                  RowCenterService(),
                  SizedBox(height: 8.h),
                  RowCenterService(),
                  SizedBox(height: 8.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
