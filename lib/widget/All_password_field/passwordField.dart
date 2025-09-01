import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key});

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _isHidden = true; // الحالة: إخفاء أو إظهار كلمة المرور
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'كلمة المرور',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13.sp,
            fontFamily: 'Cairo',
          ),
        ),
        SizedBox(height: 7.h),
        Directionality(
          textDirection: TextDirection.rtl,
          child: SizedBox(
            height: 38.h,
            child: TextField(
              controller: _controller,
              obscureText: _isHidden, //  إخفاء/إظهار النص
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: '*************',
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
                suffixIcon: IconButton(
                  icon: Icon(
                    _isHidden ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isHidden = !_isHidden; // ⬅️ تغيير الحالة
                    });
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
