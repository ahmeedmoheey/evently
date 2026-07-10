  import 'package:evently/custom_widgets/custom_elevated_button.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/utils/assets_manager.dart';
  import 'package:evently/utils/color_manager.dart';
import 'package:evently/utils/routes_manager.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../custom_widgets/custom_text_field.dart';

  class LoginScreen extends StatelessWidget {
    const LoginScreen({super.key});

    @override
    Widget build(BuildContext context) {
      return  Scaffold(
        body: SafeArea(child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Center(child: Image.asset(AssetsManager.logo)),
              const SizedBox(height: 26,),
             CustomTextField(hintText: "Email", iconPath: AssetsManager.email),
              const SizedBox(height: 16,),
             CustomTextField(hintText: "Password", iconPath: AssetsManager.lock,suffixIcon: Padding(
               padding: const EdgeInsets.all(8.0),
               child: SvgPicture.asset(AssetsManager.eyeSlash),
             ),),
              SizedBox(height: 16,),
              Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {

                      GoRouter.of(context).push(RoutesManager.kResetPass);
                    },
                    child: Text("Forget Password?",
                      style:
                    AppStyle.textStyle16.copyWith(color: ColorManager.navyBlue,decoration: TextDecoration.underline,decorationColor: ColorManager.navyBlue),),
                  )),
              const SizedBox(height: 26,),
           CustomElevatedButton(text: "Login"),

              const SizedBox(height: 26,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't Have Account?",style: AppStyle.textStyle16.copyWith(color: ColorManager.black),),
                  const SizedBox(width: 8,),
                  GestureDetector(
                      onTap: () {
                        GoRouter.of(context).push(RoutesManager.kRegister);
                      },
                      child: Text("Create Account",style: AppStyle.textStyle16.copyWith(color: ColorManager.navyBlue,decoration: TextDecoration.underline, decorationColor: ColorManager.navyBlue),)),
                ],
              )




            ],
          ),
        )),
      );
      
    }
    







  }





