import 'dart:ui';

import 'package:evently/utils/color_manager.dart';
import 'package:flutter/src/painting/text_style.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyle {
  static  TextStyle textStyle16 = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 16,
    color: ColorManager.grey,
    fontStyle: FontStyle.italic,


  );
  static  TextStyle textStyle20 = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 20,
    color: ColorManager.white,

  );
}