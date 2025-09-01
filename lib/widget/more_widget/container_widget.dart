import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget({
    super.key,
    this.text,
    this.icon2,
    this.icon1,
    this.width1,
    this.width2,
  });
  final String? text;
  final IconData? icon2;
  final IconData? icon1;
  final double? width1;
  final double? width2;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 44.h,
        width: 344.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            SizedBox(width: width1),
            Icon(icon2, size: 25.sp),
            SizedBox(width: width2),
            Text(
              text ?? '',
              style: TextStyle(fontSize: 18.sp, fontFamily: 'Cairo'),
            ),
            Icon(icon1, size: 35.sp, color: Color(0xffB22023)),
          ],
        ),
      ),
    );
  }
}
