import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hintText, required this.iconPath, this.suffixIcon});
  final String hintText ;
  final String iconPath ;
  final Widget? suffixIcon ;

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16)
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(iconPath,width: 20,height: 20,),
          ),
          hintText: hintText,
          suffixIcon: suffixIcon


      ),
    );
  }
}
