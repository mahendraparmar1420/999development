/// File Name :signup.dart
/// Created by: Jigar Bhakhar
/// Created Date : 10-Nov-2023
/// Purpose : User registration view
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Login/bloc/create_user_bloc.dart';
import 'package:treak_and_trail/API/Login/entity/create_user_request.dart';
import 'package:treak_and_trail/Screen/signup/Registration_Api/registration_bloc.dart';
import 'package:treak_and_trail/Screen/signup/Registration_Api/registration_response.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/image_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/GlobalTextField.dart';
import '../../Utils/backgroundImage.dart';
import '../../Utils/global_text_span.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  ///controller
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController userNameController= TextEditingController();
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  SignUpBloc signUpBloc = SignUpBloc();
  CreateUserBloc createUserBloc =CreateUserBloc();
  CreateUserRequest createUserRequest = CreateUserRequest();



  @override
  void initState() {
    var inputString = "jaydeep123|1736971508|aVLejCamCIN4vs4LeadRexb45f0oYa6YGudUG0owV57|ed38a625d8c2aafc52250b07773ecabc3d9970061ad49af8cd1f1aeef2a8097e";

    var base64Str = base64Encode(utf8.encode(inputString));
    print("base---------->${base64Str}"); // TODO: implement initState
    super.initState();
  }



  // createUserStateListener() {
  //   createUserBloc.createUserState.listen((value) async {
  //     print("res---->${value}");
  //
  //     // if (value.isCompleted()) {
  //     //   if (value.data != null) {
  //     //     if (value.data?.data != null) {
  //     //       print("res---------->${value.data!.data}");
  //     //     } else {
  //     //       print("Data is null");
  //     //       setState(() {});
  //     //     }
  //     //   }
  //     // }
  //
  //     if (value.isError()) {
  //       showToastMessage(
  //         text: StringConstraint.somethingWentWrong,
  //         context: context,
  //       );
  //       print("Error..........${value.error}");
  //     }
  //   });
  // }
  createUserStateListener() {
    print("1111111");
    createUserBloc.createUserState.listen((value) async {
      print("222222");

      if (value.isCompleted()) {

        if (value.data != null) {
          // if (value.dat = null) {
          //   print("res---------->${value.data}");
          //   // Your logic when data is available
          // } else {
          //   print("Data is null");
          //   setState(() {});
          // }
        } else {
          print("Value data is null");
          // Handle the case when value.data is null
        }
      }

      if (value.isError()) {
        showToastMessage(
          text: StringConstraint.somethingWentWrong,
          context: context,
        );
        if (value.error != null) {
          print("Error..........${value.error}");
        } else {
          print("Error is null");
        }
      }
    });
  }
  bool showPassword = true;
  bool termsPolicy = false;
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 100, horizontal: 40),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ///image
              Center(
                  child: SizedBox(
                      height: 40,
                      child: Image.asset(
                        "assets/images/999logo_m_300x.png",
                      ))),
              WidgetSpace.verticalSpace(100),

              ///first name
              GlobalTextField(
                controller: firstNameController,
                textInputType: TextInputType.text,
                labeltext: HintStringConstraint.firstName,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ErrorStringConstraint.firstName;
                  }
                  return null;
                },
              ),
              WidgetSpace.verticalSpace(10),

              ///lastname
              GlobalTextField(
                controller: lastNameController,
                textInputType: TextInputType.text,
                labeltext: HintStringConstraint.lastName,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ErrorStringConstraint.lastName;
                  }
                  return null;
                },
              ),

              WidgetSpace.verticalSpace(10),

              ///email address
              GlobalTextField(
                controller: emailAddressController,
                textInputType: TextInputType.emailAddress,
                labeltext: HintStringConstraint.email,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ErrorStringConstraint.entreEmail;
                  } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                      .hasMatch(value)) {
                    return ErrorStringConstraint.validEmail;
                  }
                  // Return null if the input is valid
                  return null;
                },
              ),
              WidgetSpace.verticalSpace(10),

              GlobalTextField(
                controller: phoneNumberController,
                textInputType: TextInputType.number,
                labeltext: HintStringConstraint.mobileNumber,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ErrorStringConstraint.mobileNum;
                  } else if (!RegExp(r'^\d{10}$')
                      .hasMatch(value)) {
                    return ErrorStringConstraint.mobileNum;
                  }
                  // Return null if the input is valid
                  return null;
                },
              ),
              WidgetSpace.verticalSpace(10),

              ///password
              TextFormField(
                cursorColor: Colors.black,
                keyboardType: showPassword
                    ? TextInputType.visiblePassword
                    : TextInputType.text,
                controller: passwordController,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                obscureText: !showPassword,
                style:
                    FontStyleConstraint.poppinsRegular12(AppColors.blackColor),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ErrorStringConstraint.entrePass;
                  } else if (value.length < 6) {
                    return ErrorStringConstraint.char6Pass;
                  } else if (!RegExp(r'^(?=.*[a-zA-Z])(?=.*\d).+$')
                      .hasMatch(value)) {
                    return ErrorStringConstraint.validPass;
                  }
                  return null;
                },
                onChanged: (value) {
                  RegExp alphaNumeric = RegExp(r'^[a-zA-Z0-9]');
                  setState(() {});
                },
                decoration: InputDecoration(
                  suffixIcon: InkWell(
                    onTap: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                    child: Icon(
                      showPassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 25,
                      color: AppColors.blackColor,
                    ),
                  ),
                  labelText: HintStringConstraint.entrePass,
                  hintText: HintStringConstraint.entrePass,
                  counter: const SizedBox.shrink(),
                  contentPadding: const EdgeInsets.fromLTRB(0, 10, 10, 10),
                  filled: true,
                  fillColor: AppColors.whiteColor,
                  errorStyle: FontStyleConstraint.montserratRegular12(
                      AppColors.blackColor),
                ),
              ),
              WidgetSpace.verticalSpace(20),

              ///terms and condition check box
              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.zero,
                    child: Checkbox(
                      visualDensity: VisualDensity.comfortable,
                      value: isChecked,
                      onChanged: (bool? value) {
                        setState(() {
                          isChecked = value ?? false;
                          print("----------->${isChecked}");
                        });
                      },
                    ),
                  ),

                  Text(
                    StringConstraint.agreeTheTermsOfUseAndPrivacyPolicy,
                    style: FontStyleConstraint.poppinsMedium8(
                        AppColors.blackColor),
                  ), //Text
                ],
              ),
              WidgetSpace.verticalSpace(30),
              ///create account button
              ButtonUI(
                  onTap: () {
                    if (firstNameController.text.isEmpty) {
                      ErrorStringConstraint.firstName.showToast(context);
                    }
                   else if (lastNameController.text.isEmpty) {
                      ErrorStringConstraint.firstName.showToast(context);
                    }
                   else if (emailAddressController.text.isEmpty) {
                      ErrorStringConstraint.entreEmail.showToast(context);
                    }
                    else if (phoneNumberController.text.isEmpty) {
                      ErrorStringConstraint.mobileNum.showToast(context);
                    }
                    else if (passwordController.text.isEmpty) {
                      ErrorStringConstraint.passwordRequire.showToast(context);
                      return;
                    }else if (isChecked == false) {
                      ErrorStringConstraint.agree.showToast(context);
                    }else{
                      String fullName = "${firstNameController} ${lastNameController}";
                      String username = removeAfterAtSymbol("jaydeep11223@gmail.com");
                      // String username = removeAfterAtSymbol(emailAddressController.text);
                      print("username -------------> ${username}");

                      // createUserBloc.createUserDs(
                      //     createUserRequest:CreateUserRequest(
                      //         username: username,
                      //         lastName: lastNameController.text,
                      //         firstName: firstNameController.text,
                      //         email: emailAddressController.text,
                      //         phone: phoneNumberController.text,
                      //         userEmail: emailAddressController.text,
                      //         displayName: fullName,
                      //         userLogin: emailAddressController.text,
                      //         userNicename:fullName,
                      //         userPass: passwordController.text
                      //     ));




                      // Navigator.pushNamed(
                      //     context, RouteNameConstraint.bottomNavigationBar);
                    }
                    createUserBloc.createUserDs(
                        createUserRequest:CreateUserRequest(

                            userEmail: "mayku72@gmail.com",
                            userLogin:"mayku72",
                            username: "mayku72",
                            userPass: "User@123",
                            email: "mayku72@gmail.com",
                            userNicename:"mayku parmar",
                            displayName: "mayku parmar",
                            phone: "7016164767",
                            firstName: "mayku",
                            lastName: "parmar",
                        ));
                          createUserStateListener();

                  },
                  width: 200,
                  buttonName: StringConstraint.createAccount,
                  borderRadius: BorderRadius.circular(8),
                  textStyle: FontStyleConstraint.montserratRegular14(
                      AppColors.whiteColor,
                      fontWeight: FontWeight.w900),
                  buttonColor: AppColors.slideActiveColor),
              WidgetSpace.verticalSpace(20),

              ///go to login
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                      context, RouteNameConstraint.signInScreen);
                },
                child: GlobalTextSpan(
                    boldtext: StringConstraint.oR,
                    simpletext: StringConstraint.loginToYourAcc,
                    boldStyle: FontStyleConstraint.montserratRegular10(
                        AppColors.blackColor),
                    simpleStyle: FontStyleConstraint.montserratRegular10(
                        AppColors.slideActiveColor)),
              )
            ],
          ),
        ),
      ),
    );
  }
  String removeAfterAtSymbol(String email) {
    int atIndex = email.indexOf('@');

    if (atIndex != -1) {
      return email.substring(0, atIndex);
    } else {
      return email;
    }
  }
}
