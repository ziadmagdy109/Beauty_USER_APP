import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';

class RulesPage extends StatelessWidget {
  const RulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'الشروط والاحكام', heightAppBar: 60.h),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                buildBulletPoint('يجب استخدام التطبيق بشكل قانوني وشخصي فقط.'),
                buildBulletPoint(
                  'يلتزم المستخدم بتقديم معلومات دقيقة عند التسجيل أو الحجز.',
                ),
                buildBulletPoint(
                  'يتحمل المستخدم مسؤولية صحة عنوان الطلب وتفاصيل الخدمة المطلوبة.',
                ),
                buildBulletPoint(
                  'يحق للتطبيق تعديل أو إلغاء أي حجز في حال وجود خرق للشروط.',
                ),
                buildBulletPoint(
                  'استخدام التطبيق يعني موافقتك على هذه الشروط.',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl, // تخلي النقطة يمين
        children: [
          Text('• ', style: TextStyle(fontSize: 14, fontFamily: 'Cairo')),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 14, fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }
}
