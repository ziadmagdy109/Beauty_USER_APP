import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RateWidget extends StatefulWidget {
  const RateWidget({super.key});

  @override
  State<RateWidget> createState() => _RateWidgetState();
}

class _RateWidgetState extends State<RateWidget> {
  int _rating = 0;

  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // تبدأ من اليمين
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center, // وسط الشاشة
        children: List.generate(5, (index) {
          return IconButton(
            onPressed: () {
              setState(() {
                _rating = index + 1;
              });
            },
            icon: Icon(
              Icons.star,
              color: (index < _rating) ? Colors.amber : Colors.grey,
              size: 40,
              textDirection: TextDirection.ltr,
            ),
          );
        }),
      ),
    );
  }
}
