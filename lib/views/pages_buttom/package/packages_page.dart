import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:service_car/views/pages_buttom/package/all_package.dart';
import 'package:service_car/views/pages_buttom/package/my_package.dart';
import 'package:service_car/widget/All_AppBar_widget/appbar_widget_no_arrow.dart';

class PackagesPage extends StatefulWidget {
  const PackagesPage({super.key});

  @override
  State<PackagesPage> createState() => _PackagesPageState();
}

class _PackagesPageState extends State<PackagesPage> {
  int selectedIndex = 1;

  final List<String> statuses = ['باقاتي', 'الباقات'];

  Widget getContent() {
    switch (selectedIndex) {
      case 0:
        return MyPackage();
      case 1:
        return AllPackage();
      default:
        return Center(child: Text(''));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xfff6f8fb),
        appBar: AppbarWidgetNoArrow(text: 'الباقات', heightAppBar: 60.h),
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: 10.h),
              Padding(
                ////////
                padding: EdgeInsets.only(right: 8.w),
                child:
                    ///////
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 38.h,
                          width: 47.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white,
                            image: DecorationImage(
                              image: AssetImage('assets/sort.png'),
                            ),
                            border: Border.all(
                              width: 2,
                              color: Color(0xffE4E4E4),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        //////////
                        SizedBox(
                          height: 38.h,
                          width: 284.w,
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: TextField(
                              cursorColor: Colors.black,
                              textAlignVertical: TextAlignVertical.center,
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 10.h,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xffE4E4E4),
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xffeeeeef),
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                prefixIcon: Icon(Icons.search, size: 27.sp),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
              ),
              SizedBox(height: 13.h),
              Container(
                color: Color(0xfff6f8fb),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(statuses.length, (index) {
                    final isSelected = index == selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Color(0xffB22023)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          statuses[index],
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontFamily: 'Cairo',
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(
                height:
                    MediaQuery.of(context).size.height * 0.7, // أو حسب الحاجة
                child: getContent(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
