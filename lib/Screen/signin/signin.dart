import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/font_style_constraint.dart';
import 'package:treak_and_trail/Constraints/shared_prefrence_constraint.dart';
import 'package:treak_and_trail/Screen/NotifyListener/controller.dart';
import 'package:treak_and_trail/Screen/signin/Login_Api/login_bloc.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/global_text_span.dart';
import 'package:treak_and_trail/main.dart';

import '../../Constraints/font_constraint.dart';
import '../../Constraints/image_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/GlobalTextField.dart';
import '../../Utils/default_firebase_config.dart';
import 'Login_Api/login_response.dart';
import 'login_google_api/googleLogin_bloc.dart';
 import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  ///controller
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  SignInBloc signInBloc = SignInBloc();
  GoogleLoginBloc googleLoginBloc=GoogleLoginBloc();
  UserData signInResponse=UserData();




    listenForGoogleSignIn(){
      googleLoginBloc.googleLoginState.listen((value) {
        if(value.isCompleted()){
           signInResponse=value.data!;
           StringConstraint.userLoginSuccess.showToast(context);
           SharedPref.localStorage.setString(SharedPrefConstraint.wpUserId, signInResponse.id!);
           SharedPref.localStorage.setString(SharedPrefConstraint.cookie, signInResponse.cookie!);
           SharedPref.localStorage.setBool(SharedPrefConstraint.googleLogin, true);
           // print("id................${signInResponse.id!}");
           // print("cookie................${signInResponse.cookie!}");
           // print("divya1.........$signInResponse");
           // print("completed");
          Navigator.pushNamed(
              context, RouteNameConstraint.bottomNavigationBar);
        }
        if(value.isError()){
          StringConstraint.somethingWrong.showToast(context);
        }
      });
    }

    Future<void> googleSignInFunction(BuildContext context)async {
      final GoogleSignIn googleSignIn=GoogleSignIn(clientId: DefaultFirebaseConfig.platformOptions.iosClientId,scopes: ['email']);
      final GoogleSignInAccount? googleSignInAccount=await googleSignIn.signIn();
      if(googleSignInAccount != null) {
        final GoogleSignInAuthentication googleSignInAuthentication = await googleSignInAccount.authentication;
        final AuthCredential authCredential = GoogleAuthProvider.credential(
            idToken: googleSignInAuthentication.idToken,
            accessToken: googleSignInAuthentication.accessToken);
        UserCredential result=await FirebaseAuth.instance.signInWithCredential(authCredential);
        if(result.user !=null){
          var res = await googleSignIn.signIn();
          if(res==null){
            StringConstraint.loginCancelled.showToast(context);
          }
          else{
            var auth = await res.authentication;
            googleLoginBloc.googleLoginDS(auth.accessToken!);
          }
        }
      }
    }

  // _handleSignIn() async {
  //   try {
  //     await _googleSignIn.signIn();
  //     var user = _googleSignIn.currentUser;
  //     if (user != null) {
  //       // Use the user's email
  //       print('Email: ${user.email}');
  //     }
  //   } catch (error) {
  //     print('Error: $error');
  //   }
  // }


  @override
  void initState() {
    listenForGoogleSignIn();
    Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.home, 0);
    super.initState();
  }

  bool showPassword = true;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 40),
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [

                 Align(
                   alignment: Alignment.centerRight,
                   child: InkWell(
                     onTap: (){
                       Navigator.pushNamedAndRemoveUntil(context, RouteNameConstraint.bottomNavigationBar, (route) => false);
                     },
                     child: Text("${StringConstraint.skip}",style:TextStyle(
                       fontSize: 16,
                       fontFamily: FontConstraint.poppinsRegular,
                       color: Colors.black,
                       decoration: TextDecoration.underline
                     ),),
                   ),
                 ),

                WidgetSpace.verticalSpace(90),

                Center(

                    ///Image
                    child: SizedBox(
                        height: 40,
                        child: Image.asset(
                          "assets/images/999logo_m_300x.png",
                        ))),
                WidgetSpace.verticalSpace(100),
                ///Username field
                // GlobalTextField(
                //   controller: username,
                //   textInputType: TextInputType.text,
                //   labeltext: HintStringConstraint.usernameOrEmail,
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return ErrorStringConstraint.userNameOrEmail;
                //     }
                //     // Additional validation logic can be added here
                //     return null; // Return null if the input is valid
                //   },
                // ),
                ///email Field
                GlobalTextField(
                  controller: usernameController,
                  textInputType: TextInputType.text,
                  labeltext: HintStringConstraint.usernameOrEmail,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.userNameOrEmail;
                    }
                    // Additional validation logic can be added here
                    return null; // Return null if the input is valid
                  },
                ),
                WidgetSpace.verticalSpace(10),

                ///Password Field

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
                      return ErrorStringConstraint.passwordRequire;
                    }
                    return null;
                  },
                  onChanged: (value) {
                    RegExp alphaNumeric = RegExp(r'^[a-zA-Z0-9]');
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    hintText: HintStringConstraint.entrePass,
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
                    labelText: StringConstraint.password,
                    counter: const SizedBox.shrink(),
                    contentPadding: const EdgeInsets.fromLTRB(0, 10, 10, 10),
                    filled: true,
                    fillColor: AppColors.whiteColor,
                    errorStyle: FontStyleConstraint.montserratRegular12(
                        AppColors.blackColor),
                  ),
                ),
                WidgetSpace.verticalSpace(50),

                ///Login Button
                ButtonUI(
                    onTap: () {
                      if (usernameController.text.isEmpty) {
                        ErrorStringConstraint.userNameOrEmail.showToast(context);
                      }
                      if (passwordController.text.isEmpty) {
                        ErrorStringConstraint.passwordRequire.showToast(context);
                        return;
                      }else{
                        signInBloc.SignInDS(usernameController.text,passwordController.text);
                      }
                      // Navigator.pushNamed(
                      //     context, RouteNameConstraint.bottomNavigationBar);

                    },
                    width: 200,
                    buttonName: StringConstraint.logIn,
                    borderRadius: BorderRadius.circular(8),
                    textStyle: FontStyleConstraint.montserratRegular14(
                        AppColors.whiteColor,
                        fontWeight: FontWeight.w900),
                    buttonColor: AppColors.slideActiveColor),
                WidgetSpace.verticalSpace(20),

                ///sign up
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                        context, RouteNameConstraint.signUpScreen);
                  },
                  child: GlobalTextSpan(
                      boldtext: StringConstraint.noAccount,
                      simpletext: StringConstraint.signUp,
                      boldStyle: FontStyleConstraint.montserratRegular10(
                        AppColors.blackColor,
                      ),
                      simpleStyle: FontStyleConstraint.montserratRegular10(
                          AppColors.slideActiveColor)),
                ),
                WidgetSpace.verticalSpace(15),

                ///google button
                InkWell(
                  onTap: () {
                    googleSignInFunction(context);
                  },
                  child: Container(
                    width: size.width * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BoxDecorationCustom.borderRadius6,
                      border: Border.all(
                          color: AppColors.borderColor, width: 2),
                    ),
                    padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.006),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ///image
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 2),
                          child: Image.asset(
                            ImageConstraint.google,
                            height: 21,
                          ),
                        ),
                        WidgetSpace.horizontalSpace(12),

                        ///sign in with google
                        Text(
                          "${StringConstraint.signInWithGoogle}    ",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint
                              .montserratRegular14(
                              AppColors.blackColor),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
