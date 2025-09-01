import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppBarWidget(text: 'سياسة الخصوصية', heightAppBar: 60.h),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.0.w),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // الأيقونة
                  Stack(
                    children: [
                      Image.asset(
                        'assets/image_more/Vector 2.png',
                        height: 120.h,
                        width: 112.w,
                      ),
                      Positioned(
                        top: 30,
                        left: 30,
                        child: Image.asset(
                          'assets/image_more/Vector (1).png',
                          height: 65.h,
                          width: 56.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  // الفقرة الرئيسية
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      'نحن في [Beauty car card] نحرص على خصوصيتك ونلتزم بحماية بياناتك الشخصية. توضح هذه السياسة كيفية جمع واستخدام وحماية المعلومات التي تقدمها عند استخدامك لتطبيقنا.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // عنوان الفقرة
                  Align(
                    alignment: Alignment.centerRight,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        ' 1.المعلومات التي نجمعها',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),

                  // عناصر المعلومات
                  buildBulletPoint(
                    'قد نقوم بجمع المعلومات التالية عند استخدامك للتطبيق:',
                  ),
                  buildBulletPoint('الاسم، رقم الهاتف، والبريد الإلكتروني.'),
                  buildBulletPoint(
                    'الموقع الجغرافي لتحديد المحلات القريبة منك.',
                  ),
                  buildBulletPoint(
                    'تفاصيل الطلبات والحجوزات التي تقوم بها داخل التطبيق.',
                  ),
                  buildBulletPoint(
                    'معلومات الجهاز ونظام التشغيل لتحسين تجربة الاستخدام.',
                  ),
                  SizedBox(height: 16.h),

                  // عنوان الفقرة
                  Align(
                    alignment: Alignment.centerRight,
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        '2.كيف نستخدم المعلومات',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),

                  // عناصر الاستخدام
                  buildBulletPoint('تقديم خدماتنا بشكل دقيق وشخصي.'),
                  buildBulletPoint('إرسال إشعارات عن حالة الطلب والحجز.'),
                  buildBulletPoint('تحسين جودة التطبيق وخدماته.'),
                  buildBulletPoint('الرد على الاستفسارات وتقديم الدعم الفني.'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ودجت لعنصر القائمة (نقطة)
  Widget buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          Text(
            '• ',
            style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
          ),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 14.sp, fontFamily: 'Cairo'),
            ),
          ),
        ],
      ),
    );
  }
}
