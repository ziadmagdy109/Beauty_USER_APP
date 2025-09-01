import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/home/center_service_page.dart';

class ButtomBookNow extends StatelessWidget {
  const ButtomBookNow({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CenterServicePage()),
        );
      },
      child: Container(
        height: 25.h,
        width: 75.w,
        decoration: BoxDecoration(
          color: Color(0xffB22023),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            'احجز الان',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ),
    );
  }
}
