import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MoreWidget extends StatelessWidget {
  const MoreWidget({
    super.key,
    required this.text,
    required this.icon,
    this.color,
    this.color2,
  });
  final String text;
  final IconData icon;
  final Color? color;
  final Color? color2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            text,
            style: TextStyle(
              color: color2,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          SizedBox(width: 8.w),
          Icon(icon, size: 35.sp, color: color),
        ],
      ),
    );
  }
}
