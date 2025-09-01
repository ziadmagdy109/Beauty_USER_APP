import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/car/add_car_page.dart';
import 'package:service_car/views/pages_buttom/car/services_car_page.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget_no_arrow.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';

class MyCarPage extends StatelessWidget {
  const MyCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppbarWidgetNoArrow(text: 'سيارتي', heightAppBar: 60.h),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Directionality(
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
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontFamily: 'Cairo',
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Row(
                              children: [
                                Text(
                                  'الرياض السعوديه',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                                SizedBox(width: 100.w),
                                Icon(Icons.edit_outlined),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 300.h),
              Padding(
                padding: EdgeInsets.only(left: 25.w),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ServicesCarPage(),
                      ),
                    );
                  },
                  child: ButtomWidget(text: 'استمرار'),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddCarPage()),
            );
          },
          backgroundColor: Color(0xffB22023),
          child: Icon(Icons.add, size: 30, color: Colors.white),
        ),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.startFloat, // 👈 عشمال تحت
      ),
    );
  }
}
