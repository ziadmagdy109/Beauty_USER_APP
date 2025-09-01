import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:service_car/widget/booking_widget/item_booking_widget.dart';

class WaitPage extends StatelessWidget {
  const WaitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        //  Color(0xfff6f8fb),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
              ItemBookingWidget(text: 'منتظر'),
            ],
          ),
        ),
      ),
    );
  }
}
