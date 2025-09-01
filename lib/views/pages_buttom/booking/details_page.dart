import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/booking_widget/item_widget_details.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBarWidget(text: 'تفاصيل الحجز', heightAppBar: 60.h),
        body: ItemWidgetDetails(text: text),
      ),
    );
  }
}
