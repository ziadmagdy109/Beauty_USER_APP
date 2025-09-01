import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/booking/accept_page.dart';
import 'package:service_car/views/pages_buttom/booking/complete_page.dart';
import 'package:service_car/views/pages_buttom/booking/rejected_page.dart';
import 'package:service_car/views/pages_buttom/booking/wait_page.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget_no_arrow.dart';

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  int selectedIndex = 3;

  final List<String> statuses = ['ملغي', 'مكتمل', 'موافقة', 'منتظر'];

  Widget getContent() {
    switch (selectedIndex) {
      case 3:
        return WaitPage();
      case 2:
        return AcceptPage();
      case 1:
        return CompletePage();
      case 0:
        return RejectedPage();
      default:
        return Center(child: Text(''));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppbarWidgetNoArrow(text: 'حجوزاتي', heightAppBar: 60.h),
        body: Column(
          children: [
            SizedBox(height: 7.h),
            Container(
              color: Color(0xfff6f8fb),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(statuses.length, (index) {
                  final isSelected = index == selectedIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(0xffB22023)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        statuses[index],
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Cairo',
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(child: getContent()),
          ],
        ),
      ),
    );
  }
}
