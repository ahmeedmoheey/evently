import 'package:flutter/material.dart';

import '../utils/app_style.dart';
import '../utils/color_manager.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return     ElevatedButton(

        style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.navyBlue,
            shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16))
        ),
        onPressed: () {

        }, child: Center(child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Text(text,style: AppStyle.textStyle20,),
    )));
  }
}
