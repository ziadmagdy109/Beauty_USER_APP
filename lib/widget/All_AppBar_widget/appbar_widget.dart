import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/home_widget/arrow_buttom.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final Widget? extraWidget; // ويدجت إضافية اختيارية

  const AppBarWidget({
    super.key,
    this.extraWidget,
    required this.text,
    required this.heightAppBar,
  });
  final String text;
  final double heightAppBar;
  @override
  Size get preferredSize => Size.fromHeight(80.h);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: heightAppBar,
      color: Color(0xfff6f8fb),
      padding: EdgeInsets.only(top: 20.h),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // العنوان في المنتصف
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
              fontSize: 24.sp,
            ),
          ),

          // السهم في اليمين
          Positioned(
            right: 20.w,
            child: ArrowButton(
              icon: Icons.arrow_forward_ios,
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ),

          // ويدجت إضافية على اليسار (لو تم تمريرها)
          if (extraWidget != null) Positioned(left: 20.w, child: extraWidget!),
        ],
      ),
    );
  }
}
