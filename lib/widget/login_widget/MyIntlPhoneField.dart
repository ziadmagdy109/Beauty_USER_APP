import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class MyIntlPhoneField extends StatelessWidget {
  const MyIntlPhoneField({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'رقم الهاتف',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13.sp,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 7.h),
        Directionality(
          textDirection: TextDirection.ltr,
          child: SizedBox(
            height: 53.h,
            child: IntlPhoneField(
              textAlign: TextAlign.right,
              //
              decoration: InputDecoration(
                hintText: 'ادخل رقم الهاتف',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.grey, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(
                    color: Color(0xffb12023), // لون لما الحقل يكون مركز
                    width: 2,
                  ),
                ),
              ),
              //
              initialCountryCode: 'EG', // اختياري: الدولة الافتراضية
              onChanged: (phone) {
                print('الرقم الكامل: ${phone.completeNumber}');
                print('كود الدولة: ${phone.countryCode}');
                print('الرقم: ${phone.number}');
              },
            ),
          ),
        ),
      ],
    );
  }
}
