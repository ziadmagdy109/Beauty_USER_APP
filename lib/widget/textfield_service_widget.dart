import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextfieldServiceWidget extends StatelessWidget {
  const TextfieldServiceWidget({super.key, required this.hinttext, this.icon});
  final String hinttext;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: TextField(
        textAlign: TextAlign.right,
        textDirection: TextDirection.rtl, // 👉 يخلي الكتابة من اليمين لليسار
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(right: 16),
          hintText: hinttext,
          filled: true,
          fillColor: Colors.white,
          isDense: false,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
              color: Color(0xffb12023), // لون لما الحقل يكون مركز
              width: 2,
            ),
          ),
          prefixIcon: Icon(icon, size: 22), // 👈 أيقونة على الشمال
        ),
        style: TextStyle(fontSize: 16.sp),
      ),
    );
  }
}
