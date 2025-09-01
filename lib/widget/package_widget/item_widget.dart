import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/package/payment_page.dart';
import 'package:service_car/views/pages_buttom/package/qr_page.dart';
import 'package:service_car/widget/rowpackage_widget.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    this.textOne,
    this.textTwo,
    this.price,
    this.follow,
  });
  final String? textOne;
  final String? textTwo;
  final String? price;
  final String? follow;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Center(
          child: Container(
            height: 404.h,
            width: 315.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),

            ///
            child: Column(
              children: [
                Text(
                  textOne!,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                Text(
                  textTwo!,
                  style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
                ),
                SizedBox(height: 5.h),
                //
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Color(0xffB22023),
                          width: 1.5,
                        ),
                      ),
                      child: follow != null && follow!.isNotEmpty
                          ? GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PaymentPage(),
                                  ),
                                );
                              },
                              child: Text(
                                follow!,
                                style: TextStyle(
                                  color: Color(0xffB22023),
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            )
                          : GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => QrPage(),
                                  ),
                                );
                              },
                              child: Icon(
                                Icons.qr_code,
                                color: Color(0xffB22023),
                                size: 24,
                              ),
                            ),
                    ),
                    ////////
                    Text(
                      price!,
                      style: TextStyle(
                        color: Color(0xffB22023),
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
                //
                Divider(thickness: 1, indent: 15, endIndent: 15),
                //
                RowPackageWidget(text: 'خدمات الفحص'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'خدمات الإطارات'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'وكلات السيارات'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'المساعدة علي الطريق'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'مغاسل السيارات'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'البطاريات'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'التقدير والجماية'),
                SizedBox(height: 10.h),
                RowPackageWidget(text: 'مراكز PDR'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
