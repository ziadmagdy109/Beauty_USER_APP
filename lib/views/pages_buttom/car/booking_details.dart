import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/car/add_adress_page.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';
import 'package:service_car/widget/textfield_service_widget.dart';

class BookingDetails extends StatefulWidget {
  const BookingDetails({super.key});

  @override
  State<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends State<BookingDetails> {
  String selectedServiceLocation = ''; // 'outdoor' or 'center'

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'تفاصيل الحجز', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 50.h),
              TextfieldServiceWidget(
                hinttext: 'التاريخ',
                icon: Icons.calendar_month,
              ),
              SizedBox(height: 15.h),
              TextfieldServiceWidget(
                hinttext: 'الوقت',
                icon: Icons.access_time,
              ),
              SizedBox(height: 25.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'مكان الخدمة',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Cairo',
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      height: 91.h,
                      width: 335.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          buildServiceOption(
                            title: 'الخدمة في الخارج',
                            value: 'outdoor',
                          ),
                          Divider(indent: 15, endIndent: 15),
                          buildServiceOption(
                            title: 'الخدمة في المركز',
                            value: 'center',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              //
              SizedBox(height: 170.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddAdressPage()),
                  );
                },
                child: ButtomWidget(text: 'استمرار'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildServiceOption({required String title, required String value}) {
    bool isSelected = selectedServiceLocation == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedServiceLocation = value;
        });
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // دائرة الاختيار
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xffB22023), width: 1.5),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Color(0xffB22023),
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),

            // عنوان الخيار
            Text(
              title,
              style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
            ),
          ],
        ),
      ),
    );
  }
}
