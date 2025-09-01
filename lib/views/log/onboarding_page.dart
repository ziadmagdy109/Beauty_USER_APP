import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:service_car/views/log/Login_page.dart';

class OnBoardingPage extends StatelessWidget {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd(context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: Colors.white,
      key: introKey,
      pages: [
        PageViewModel(
          title: "(Beauty car card) مرحبا بك في تطبيق ",
          bodyWidget: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              ' كل خدمات سيارتك... في مكان واحد '
              'اكتشف أقرب ورش ومراكز خدمة بجودة عالية، وسهّل على نفسك مشاوير الصيانة\n'
              'والغسيل والمساعدة على الطريق.',
              style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
              textAlign: TextAlign.center,
            ),
          ),
          image: Center(child: Image.asset('assets/image_login/screen_1.png')),
        ),
        PageViewModel(
          title: 'بكل سهولة (Beauty car card) في تطبيق ',
          bodyWidget: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              'امسح رمز QR واستعرض خدمات الورشة أو العرض الخاص.\n'
              'كل التفاصيل توصلك مباشرة - من الأسعار للتقييمات - بدون أي تعب!',
              style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
              textAlign: TextAlign.center,
            ),
          ),
          image: Center(child: Image.asset('assets/image_login/screen_2.png')),
        ),
        PageViewModel(
          title: "  (Beauty car card) في تطبيق \n",
          bodyWidget: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              ' خدمتك جاهزة... وأنت مرتاح\n'
              'وفّر وقتك ومجهودك، وسيب علينا العناية بسيارتك.\n'
              'خدمات احترافية توصلك بسهولة... وقت ما تحتاج.',
              style: TextStyle(fontSize: 16.sp, fontFamily: 'Cairo'),
              textAlign: TextAlign.center,
            ),
          ),
          image: Center(child: Image.asset('assets/image_login/screen_3.png')),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      showSkipButton: true,
      skip: const Text(
        'تخطي',
        style: TextStyle(color: Color(0xffb12023), fontWeight: FontWeight.bold),
      ),
      next: const Text(
        'التالي',
        style: TextStyle(color: Color(0xffb12023), fontWeight: FontWeight.bold),
      ),
      done: const Text(
        "ابدأ",
        style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xffb12023)),
      ),
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: Colors.grey,
        activeColor: Color(0xffb12023),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
    );
  }
}
