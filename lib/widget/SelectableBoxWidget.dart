import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectableBoxWidget extends StatefulWidget {
  const SelectableBoxWidget({super.key, required this.hinttext});

  final String hinttext;

  @override
  State<SelectableBoxWidget> createState() => _SelectableBoxWidgetState();
}

class _SelectableBoxWidgetState extends State<SelectableBoxWidget> {
  bool isTapped = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isTapped = !isTapped;
          });
        },
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SizedBox(
            width: 320.w,
            child: Container(
              padding: EdgeInsets.all(8),
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: isTapped ? Color(0xffb12023) : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Text(
                widget.hinttext,
                style: TextStyle(color: Colors.black, fontSize: 16.sp),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
