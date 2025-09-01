import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/sort_widget_page.dart';

class SearchAreaAppbar extends StatelessWidget {
  const SearchAreaAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 10.w),
        SizedBox(
          height: 35.h,
          width: 47.w,
          child: TextField(
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffE4E4E4), width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xffeeeeef)),
                borderRadius: BorderRadius.circular(30),
              ),
              suffixIcon: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SortWidgetPage()),
                  );
                },
                child: Image.asset('assets/sort.png'),
              ),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        //////////
        SizedBox(
          height: 38.h,
          width: 284.w,
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xffE4E4E4), width: 2),
                  borderRadius: BorderRadius.circular(30),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xffeeeeef)),
                  borderRadius: BorderRadius.circular(30),
                ),
                prefixIcon: Icon(Icons.search, size: 27.sp),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
