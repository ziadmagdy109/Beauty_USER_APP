import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemWidgetDetails extends StatelessWidget {
  const ItemWidgetDetails({super.key, required this.text});
  final String text;

  Widget buildSection(String title, List<Widget> children) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Color(0xffB22023),
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: children,
            ),
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }

  Widget buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Text(
              "$label $value",
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'الحالة',
                    style: TextStyle(
                      color: Color(0xffB22023),
                      fontSize: 18.sp,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(width: 5.w),
                  Chip(
                    label: Text(
                      text,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    backgroundColor: Color(0xffE4E4E4),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              buildSection("نوع السيارة", [
                buildRow("X5 :", "طراز السيارة "),
                buildRow("NJ-1234 :", "رقم الشاسية"),
                buildRow("اللون :", "ذهبي"),
              ]),
              buildSection("تفاصيل الحجز", [
                buildRow("اسم المحل :", "المركز المتخصص"),
                buildRow("67d8d6717d :", "رقم التعريف الخاص بالطلب"),
                buildRow("التاريخ :", "16/4/2025"),
                buildRow("الوقت :", "من 05:14 ص  إلى 06:14 ص"),
                buildRow("العنوان :", "جدة، السعودية"),
              ]),
              buildSection("تفاصيل الخدمة", [
                buildRow("مكان الخدمة :", "في المركز"),
                buildRow("اسم الخدمة :", "غسيل سيارات"),
              ]),
              buildSection("تفاصيل العميل", [buildRow("الاسم :", "أحمد")]),
            ],
          ),
        ),
      ),
    );
  }
}
