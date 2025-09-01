import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/booking/details_page.dart';
import 'package:service_car/views/pages_buttom/booking/rate_page.dart';

class ItemBookingWidget extends StatelessWidget {
  const ItemBookingWidget({super.key, this.image, required this.text});
  final String? image;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsPage(text: text)),
        );
      },
      child: Directionality(
        textDirection: TextDirection.rtl, // من اليمين لليسار
        child: Container(
          height: 90.h,
          width: 344.w,
          padding: const EdgeInsets.only(left: 12),
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // صورة السيارة
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/front-view-black-sedan-sport-car-bridge 1.png',
                  height: double.infinity,
                  width: 80.w,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: 12.w),

              // النصوص
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4.h),
                    Text(
                      'رقم السيارة',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16.sp,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'NYC-9999',
                      style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'الرياض السعوديه',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),

              // التاريخ و ID و أيقونة
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 4.h),
                  Text(
                    '67fd9ba3b',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '4/9/2025',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  SizedBox(height: 6.h),
                  image != null
                      ? GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RatePage(),
                              ),
                            );
                          },
                          child: Image.asset(image!),
                        )
                      : const SizedBox.shrink(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
