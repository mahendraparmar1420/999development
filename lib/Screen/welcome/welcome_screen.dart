/// File Name :welcome_screen.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : User welcome
import 'package:flutter/material.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/image_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/backgroundImage.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3),()=>Navigator.pushNamed(context, RouteNameConstraint.signInScreen));
  }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            ///background image
            const BackgroundImage(src: ImageConstraint.welcome),

            ///logo
            Padding(
              padding: const EdgeInsets.only(top: 48.0),
              child: AspectRatio(
                  aspectRatio: 4,
                  child: Image.asset(
                    ImageConstraint.logo,
                  )),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 110.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ///Welcome To Trek and Trail
                    RichText(
                        text: TextSpan(children: [
                      TextSpan(
                          text: "${StringConstraint.welcomeTo} ",
                          style: FontStyleConstraint.plusJakartaSansBold25(
                              AppColors.whiteColor)),
                      TextSpan(
                          text: StringConstraint.trekTrail,
                          style: FontStyleConstraint.plusJakartaSansBold25(
                              AppColors.buttonColor)),
                    ])),
                    WidgetSpace.verticalSpace(30),

                    ///Existing Customer
                    // Text(
                    //   StringConstraint.existingCustomer,
                    //   style: FontStyleConstraint.plusJakartaSansRegular10(
                    //       AppColors.whiteColor),
                    // ),
                    // WidgetSpace.verticalSpace(10),
                    //
                    // ///Sign in button
                    // ButtonUI(
                    //     onTap: () {
                    //       ///login screen show
                    //       Navigator.pushNamed(context, RouteNameConstraint.signInScreen);
                    //     },
                    //     width: size.width * 0.55,
                    //     borderRadius: BoxDecorationCustom.borderRadius6,
                    //     textStyle: FontStyleConstraint.poppinsRegular1275(
                    //         AppColors.whiteColor),
                    //     buttonColor: AppColors.buttonColor,
                    //     buttonName: StringConstraint.signIn),
                    // WidgetSpace.verticalSpace(10),
                    //
                    // ///Create new account
                    // InkWell(
                    //   onTap: () {
                    //     ///registration screen show
                    //     Navigator.pushNamed(context, RouteNameConstraint.signUpScreen);
                    //   },
                    //   child: RichText(
                    //       text: TextSpan(children: [
                    //     TextSpan(
                    //         text: StringConstraint.newCustomer,
                    //         style: FontStyleConstraint.plusJakartaSansRegular10(
                    //             AppColors.whiteColor)),
                    //     TextSpan(
                    //         text: StringConstraint.createNewAccount,
                    //         style: FontStyleConstraint.plusJakartaSansRegular10(
                    //             AppColors.buttonColor)),
                    //   ])),
                    // ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


