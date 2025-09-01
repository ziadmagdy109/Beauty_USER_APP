import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbarWidgetNoArrow extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget? extraWidget; // ويدجت إضافية اختيارية

  const AppbarWidgetNoArrow({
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
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Container(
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
          ],
        ),
      ),
    );
  }
}
