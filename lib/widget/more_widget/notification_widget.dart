import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({super.key, required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10.w),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: const Color(0xfff6f8fb),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Row(
        children: [
          SizedBox(width: 10.w),
          // النصوص (العنوان، الوصف، التاريخ)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'نص يحتوي على عنوان الإشعار',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  'يوجد هنا جملة تعبر عن التفاصيل الخاصه بعنوان الإشعار سواء كان...',
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontFamily: 'Cairo',
                    color: Colors.black54,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  '15 إبريل، 2025 - PM 12:34',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: 'Cairo',
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Image.asset('assets/image_more/Frame 41776.png'),
        ],
      ),
    );
  }
}
