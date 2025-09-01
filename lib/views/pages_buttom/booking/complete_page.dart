import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:service_car/widget/booking_widget/item_booking_widget.dart';

class CompletePage extends StatelessWidget {
  const CompletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        //  Color(0xfff6f8fb),
        body: SingleChildScrollView(
          child: Column(
            children: [
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
              ItemBookingWidget(
                image: 'assets/chat-bubble-oval-left.png',
                text: 'مكتمل',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
