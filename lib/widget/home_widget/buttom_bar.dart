// import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/booking/bookings_page.dart';
import 'package:service_car/views/pages_buttom/home/home_page.dart';
import 'package:service_car/views/pages_buttom/more/more_page.dart';
import 'package:service_car/views/pages_buttom/car/my_car_page.dart';
import 'package:service_car/views/pages_buttom/package/packages_page.dart';

class ButtomBar extends StatefulWidget {
  const ButtomBar({super.key});

  @override
  State<ButtomBar> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<ButtomBar> {
  int _currentIndex = 4;

  final List<Widget> _pages = [
    MorePage(),
    MyCarPage(),
    PackagesPage(),
    BookingsPage(),
    HomePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f8fb),
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            indicatorColor: Colors.transparent,
            labelTextStyle: MaterialStateProperty.resolveWith<TextStyle>((
              states,
            ) {
              if (states.contains(MaterialState.selected)) {
                return TextStyle(
                  fontSize: 16.sp,
                  color: Color(0xffB22023),
                  fontWeight: FontWeight.bold,
                );
              } else {
                return TextStyle(fontSize: 14.sp, color: Colors.black);
              }
            }),
          ),
          child: NavigationBar(
            backgroundColor: Colors.transparent,
            height: 60.h,
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            destinations: [
              NavigationDestination(
                icon: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: Image.asset('assets/image_buttom/menu-hamburger.png'),
                ),
                label: 'المزيد',
              ),
              NavigationDestination(
                icon: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: Image.asset('assets/image_buttom/car.png'),
                ),
                label: 'سيارتي',
              ),
              NavigationDestination(
                icon: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: Image.asset('assets/image_buttom/cube.png'),
                ),
                label: 'الباقات',
              ),
              NavigationDestination(
                icon: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: Image.asset('assets/image_buttom/briefcase.png'),
                ),
                label: 'حجوزاتي',
              ),
              NavigationDestination(
                icon: SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: Image.asset('assets/image_buttom/home.png'),
                ),
                label: 'الرئيسية',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
