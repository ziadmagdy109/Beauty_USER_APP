import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:service_car/widget/home_widget/item_center_service_widget.dart';

class RowCenterService extends StatelessWidget {
  const RowCenterService({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ItemCenterServiceWidget(
          colorOne: Color(0xffB22023),
          colorTwo: Color(0xffB22023),
          text: 'مغلق',
          image: 'assets/image_center_service/full-car-parking-lot-mall 1.png',
        ),
        ItemCenterServiceWidget(
          colorOne: Colors.green,
          colorTwo: Colors.green,
          text: 'مفتوح',
          image: 'assets/image_center_service/image 2.png',
        ),
      ],
    );
  }
}
