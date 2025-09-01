import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/car/booking_details.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';
import 'package:service_car/widget/SelectableBoxWidget.dart';

class ServicesCarPage extends StatelessWidget {
  const ServicesCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'الخدمات', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 50.h),
              SelectableBoxWidget(hinttext: 'مغاسل السيارات'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'وكلات السيارات'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'خدمات التقدير والحماية'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'bdr 4 مراكز'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'خدمات الاطارات'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'خدمة المساعدة علي الطريق'),
              SizedBox(height: 15.h),
              SelectableBoxWidget(hinttext: 'خدمات الفحص'),
              SizedBox(height: 50.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BookingDetails()),
                  );
                },
                child: ButtomWidget(text: 'استمرار'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
