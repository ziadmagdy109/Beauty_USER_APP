import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FieldVerifyPas extends StatefulWidget {
  const FieldVerifyPas({super.key});

  @override
  _FieldVerifyPasState createState() => _FieldVerifyPasState();
}

class _FieldVerifyPasState extends State<FieldVerifyPas> {
  bool _isHidden = true; // الحالة: إخفاء أو إظهار كلمة المرور
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(height: 7.h),
        Directionality(
          textDirection: TextDirection.rtl,
          child: SizedBox(
            height: 38.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.w),
              child: TextField(
                controller: _controller,
                obscureText: _isHidden, //  إخفاء/إظهار النص
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'تأكيد كلمة المرور',
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Color(0xffb12023), // لون لما الحقل يكون مركز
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
        ),
      ],
    );
  }
}
