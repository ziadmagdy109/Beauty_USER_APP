import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:service_car/widget/package_widget/item_widget.dart';

class MyPackage extends StatelessWidget {
  const MyPackage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF7F8FA),
        body: SingleChildScrollView(
          ///
          child: Column(
            children: [
              ItemWidget(
                textOne: 'الباقة الذهبية',
                textTwo: 'سنوية',
                price: '2000 SAR',
                follow: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
