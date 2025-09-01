import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemCenterServiceWidget extends StatelessWidget {
  const ItemCenterServiceWidget({
    super.key,
    required this.colorOne,
    required this.colorTwo,
    required this.text,
    required this.image,
  });
  final Color colorOne;
  final Color colorTwo;
  final String text;
  final String image;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180.h,
      width: 165.w,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        height: 300.h, // ارتفاع الكونتينر بالكامل
        width: double.infinity,
        ////////////
        child: Column(
          children: [
            Expanded(
              flex: 1, // 1 من أصل 2
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            ///////
            SizedBox(height: 6.h),
            Expanded(
              flex: 1, // النصف التاني
              child: Padding(
                padding: EdgeInsets.only(right: 5.w),
                child: Container(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'أسم المركز',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          fontFamily: 'Cairo',
                        ),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        'العنوان',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          fontFamily: 'Cairo',
                        ),
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: 3.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            ' 4,5 ',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontFamily: 'Cairo',
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: Color(0xffFCBE2B),
                            size: 15.sp,
                          ),
                          SizedBox(width: 60.w),

                          ///
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: colorOne, width: 1.5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              text,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                                fontFamily: 'Cairo',
                                color: colorTwo, // لون النص
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
