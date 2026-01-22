import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_flutter_app/constants/app_colors.dart';
import 'package:my_flutter_app/helpers/ui_helpers.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.allPrimaryColor,
      body: Padding(
  padding: EdgeInsets.symmetric(horizontal: UIHelper.kDefaulutPadding()),
  child: Center(
    child: Text(
      'Hello World',
      style: TextStyle(
        color: AppColors.c000000,
        fontSize: 15.sp,
      ),
      textAlign: TextAlign.center,
    ),
  ),
),

    );
  }
}