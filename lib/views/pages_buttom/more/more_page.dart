import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/log/Login_page.dart';
import 'package:service_car/views/pages_buttom/booking/bookings_page.dart';
import 'package:service_car/views/pages_buttom/more/call_center_page.dart';
import 'package:service_car/views/pages_buttom/more/delete_page.dart';
import 'package:service_car/views/pages_buttom/more/notification_page.dart';
import 'package:service_car/views/pages_buttom/more/privacy_policy_page.dart';
import 'package:service_car/views/pages_buttom/more/rules_page.dart';
import 'package:service_car/views/pages_buttom/more/setting_page.dart';
import 'package:service_car/widget/more_widget/more_widget.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffFEF7FE),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(100), // ارتفاع الـ AppBar
          child: Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3), // لون الظل
                  spreadRadius: 0,
                  blurRadius: 8,
                  offset: Offset(
                    0,
                    4,
                  ), // X:0 → مش من الجوانب، Y:4 → من الأسفل فقط
                ),
              ],
              color: Colors.white,
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),

            child: Row(
              children: [
                // سهم الرجوع
                Icon(Icons.arrow_back_ios, color: Colors.grey),
                SizedBox(width: 8.w),
                // الاسم والإيميل
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'مرحباً أحمد',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Cairo',
                        ),
                      ),
                      Text(
                        'ahmed@gmail.com',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                // صورة المستخدم
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(
                    'assets/image_more/Khalid.png',
                  ), // غير المسار حسب صورتك
                ),
              ],
            ),
          ),
        ),
        //
        body: Column(
          children: [
            SizedBox(height: 40.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BookingsPage()),
                );
              },
              child: MoreWidget(
                text: 'حجوزاتي',
                icon: Icons.business_center_outlined,
              ),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => NotificationPage()),
                );
              },
              child: MoreWidget(
                text: 'الاشعارات',
                icon: Icons.notifications_outlined,
              ),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingPage()),
                );
              },
              child: MoreWidget(
                text: 'الاعدادات',
                icon: Icons.settings_outlined,
              ),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PrivacyPolicyPage()),
                );
              },
              child: MoreWidget(
                text: 'سياسة الخصوصية',
                icon: Icons.description_outlined,
              ),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RulesPage()),
                );
              },
              child: MoreWidget(text: 'الشروط والاحكام', icon: Icons.gavel),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CallCenterPage()),
                );
              },
              child: MoreWidget(text: 'الدعم', icon: Icons.headset_mic),
            ),
            SizedBox(height: 20.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              child: MoreWidget(
                text: 'تسجيل خروج',
                color2: Color(0xffB22023),
                icon: Icons.logout,
                color: Color(0xffB22023),
              ),
            ),
            SizedBox(height: 15.h),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DeletePage()),
                );
              },
              child: MoreWidget(
                text: 'حذف الحساب',
                color2: Color(0xffB22023),
                icon: Icons.delete_outline,
                color: Color(0xffB22023),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
