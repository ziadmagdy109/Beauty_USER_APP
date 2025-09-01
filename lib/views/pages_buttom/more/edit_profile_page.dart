import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';
import 'package:service_car/widget/All_buttom_widget/buttom_widget.dart';
import 'package:service_car/widget/All_password_field/field_enter_pas_now.dart';
import 'package:service_car/widget/All_password_field/field_new_pas.dart';
import 'package:service_car/widget/All_password_field/field_verify_pas.dart';
import 'package:service_car/widget/textfield_service_widget.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'تعديل الملف الشخصي', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 10),
              Stack(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(
                        'assets/image_more/Khalid.png',
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Icon(
                          Icons.edit,
                          color: Color(0xffB22023),
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              //
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.only(left: 170.w),
                child: Text(
                  'تعديل الملف الشخصي',
                  style: TextStyle(fontSize: 18.sp, fontFamily: 'Cairo'),
                ),
              ),
              //
              SizedBox(height: 15.h),
              TextfieldServiceWidget(hinttext: 'احمد عبدالرحمن'),
              //
              SizedBox(height: 10.h),
              TextfieldServiceWidget(hinttext: 'Ahmed@gmail.com'),
              //
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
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
              SizedBox(height: 10.h),
              //
              ButtomWidget(text: 'حفظ'),
              //
              SizedBox(height: 10.h),
              Padding(
                padding: EdgeInsets.only(left: 220.w),
                child: Text(
                  'تغيير كلمة السر',
                  style: TextStyle(fontSize: 18.sp, fontFamily: 'Cairo'),
                ),
              ),
              SizedBox(height: 10.h),
              //
              FieldEnterPasNow(),
              SizedBox(height: 10.h),
              //
              FieldNewPas(),
              SizedBox(height: 10.h),
              //
              FieldVerifyPas(),
              SizedBox(height: 15.h),
              //
              ButtomWidget(text: 'تغيير كلمة المرور'),
            ],
          ),
        ),
      ),
    );
  }
}
