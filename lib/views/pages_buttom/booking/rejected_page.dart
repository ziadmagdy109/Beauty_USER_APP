import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RejectedPage extends StatelessWidget {
  const RejectedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        body: Center(child: Text('محتوى ملغي')),
      ),
    );
  }
}
