import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/car_wiget/item_widget_car.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';

class RequestBookCar extends StatelessWidget {
  const RequestBookCar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'تفاصيل الحجز', heightAppBar: 60.h),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ItemWidgetCar(text: 'منتظر'),
              ButtomWidget(text: 'إرسال طلب'),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
