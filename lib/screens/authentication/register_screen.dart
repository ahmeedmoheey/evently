import 'package:evently/custom_widgets/custom_elevated_button.dart';
import 'package:evently/screens/authentication/login_screen.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/utils/assets_manager.dart';
import 'package:evently/utils/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../custom_widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Register",
          style: AppStyle.textStyle20.copyWith(color: ColorManager.navyBlue),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Center(child: Image.asset(AssetsManager.logo)),
              const SizedBox(height: 16),
              CustomTextField(hintText: "Name", iconPath: AssetsManager.person),
              const SizedBox(height: 16),
              CustomTextField(hintText: "Email", iconPath: AssetsManager.email),
              const SizedBox(height: 16),

              CustomTextField(
                hintText: "Password",
                iconPath: AssetsManager.lock,
                suffixIcon: Padding(padding: EdgeInsetsGeometry.all(8),
                  child: SvgPicture.asset(AssetsManager.eyeSlash),
                ),
              ),
              const SizedBox(height: 16),

              CustomTextField(
                hintText: "Re Password",
                iconPath: AssetsManager.lock,
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(AssetsManager.eyeSlash),
                ),
              ),
              const SizedBox(height: 26),
              CustomElevatedButton(text: "Create Account"),
              const SizedBox(height: 16,),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already Have Account ?",style: AppStyle.textStyle20.copyWith(color: ColorManager.black),),
                  const SizedBox(width: 8,),
                  Text("Login",style: AppStyle.textStyle16.copyWith(color: ColorManager.navyBlue,decoration: TextDecoration.underline,decorationColor: ColorManager.navyBlue),)
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
