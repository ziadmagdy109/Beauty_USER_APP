import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/car/my_car_page.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';
import 'package:service_car/widget/textfield_service_widget.dart';

class AddCarPage extends StatelessWidget {
  const AddCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'اضف سيارة', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 30.h),
              TextfieldServiceWidget(
                hinttext: 'حدد ماركة السيارة',
                icon: Icons.arrow_back_ios,
              ),
              //
              SizedBox(height: 15.h),
              TextfieldServiceWidget(
                hinttext: 'حدد طراز السيارة',
                icon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 15.h),
              TextfieldServiceWidget(hinttext: 'رقم الشاسيه'),
              SizedBox(height: 15.h),
              TextfieldServiceWidget(hinttext: 'اللون'),
              SizedBox(height: 15.h),
              Container(
                height: 110.h,
                width: 344.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.photo_outlined, size: 70),
              ),
              SizedBox(height: 15.h),
              GestureDetector(
                onTap: () {
                  Navigator.pop(
                    context,
                    MaterialPageRoute(builder: (context) => MyCarPage()),
                  );
                },
                child: ButtomWidget(text: 'اضف سيارة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
