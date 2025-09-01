import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:service_car/views/pages_buttom/car/request_book_car.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';
import 'package:service_car/widget/textfield_service_widget.dart';

class AddAdressPage extends StatelessWidget {
  const AddAdressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'اضف عنوان', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 50.h),
              TextfieldServiceWidget(hinttext: 'العنوان'),
              SizedBox(height: 15.h),
              TextfieldServiceWidget(hinttext: 'المدينة'),
              SizedBox(height: 15.h),
              //
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: SizedBox(
                    height: 53.h,
                    child: IntlPhoneField(
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        hintText: 'ادخل رقم الهاتف',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        //
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(
                            color: Color(0xffb12023), // لون لما الحقل يكون مركز
                            width: 2,
                          ),
                        ),
                        //
                      ),
                      initialCountryCode: 'EG', // اختياري: الدولة الافتراضية
                      onChanged: (phone) {
                        print('الرقم الكامل: ${phone.completeNumber}');
                        print('كود الدولة: ${phone.countryCode}');
                        print('الرقم: ${phone.number}');
                      },
                    ),
                  ),
                ),
              ),
              //
              SizedBox(height: 15.h),
              TextfieldServiceWidget(
                hinttext: 'اختار المكان',
                icon: Icons.arrow_back_ios,
              ),
              SizedBox(height: 150.h),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RequestBookCar()),
                  );
                },
                child: ButtomWidget(text: 'اضف عنوان'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
