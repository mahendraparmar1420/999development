import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:treak_and_trail/API/Profile/Customer/bloc/Get_customer_bloc.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/Get_customer_response.dart';
import 'package:treak_and_trail/API/Profile/Customer/state/Get_customer_state.dart';
import 'package:treak_and_trail/Constraints/shared_prefrence_constraint.dart';
import 'package:treak_and_trail/Constraints/string_constraint.dart';
import 'package:treak_and_trail/Screen/profile/fluxImage.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_response.dart';
import 'package:treak_and_trail/Screen/signin/signin.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/main.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/get_user_data.dart';
import '../../Constraints/route_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/app_bar_widget.dart';
import '../../Utils/custom_loader.dart';
import 'myInformation_Api/myInformation_bloc.dart';
import 'myInformation_Api/myInformation_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool switchValue = false;

  GetCustomerBloc getCustomerBloc = GetCustomerBloc();
  GetCustomerResponse? getCustomerResponse;

  @override
  void initState() {
    if(getId() != "") {
      getAll();
    }
    myInformationViewListener();
    super.initState();
  }

  getAll() {
    getCustomerBloc.customerDs(
        token:
            "${SharedPref.localStorage.getString(SharedPrefConstraint.cookie)}");

  }

  myInformationViewListener() {
    getCustomerBloc.customerState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          getCustomerResponse = value.data;
          SharedPref.localStorage.setString(SharedPrefConstraint.userId, getCustomerResponse!.user!.id == null ? "" : getCustomerResponse!.user!.id.toString());
        });
      }
      if (value.isError()) {
        showToastMessage(
            text: StringConstraint.somethingWentWrong, context: context);
        print("Error..........${value.error}");
      }
    });
  }

  /// Stream Builder
  Widget _MyInformationWidget(Size size) => StreamBuilder<GetCustomerState>(
        stream: getCustomerBloc.customerState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Padding(
              padding: const EdgeInsets.only(top: 200),
              child: CustomLoaderOld(size: size.width * 0.2),
            );
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return mainWidget(size, context);
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return mainWidget(size, context);
          }
          return mainWidget(size, context);
        },
      );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          /// App Bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.menu, size: 30),
                Image.asset("assets/images/999logo_m_300x.png",
                    height: size.width * 0.07),
                const Padding(
                  padding: EdgeInsets.only(right: 3),
                  child: ImageIcon(
                    AssetImage("assets/images/search.png"),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          _MyInformationWidget(size)
        ],
      )),
    );
  }

  Padding mainWidget(Size size, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ///Profile Card
          getId() == ""
              ? const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(StringConstraint.loginMessage,style: TextStyle(
              fontSize: 15,
              fontFamily: FontConstraint.poppinsRegular,
              color: Colors.black,
            ),),
          )
              : Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BoxDecorationCustom.borderRadius10),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(9.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///profile Image
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                                width: size.width * 0.2,
                                child: AspectRatio(
                                    aspectRatio: 1,
                                    child: ClipOval(
                                        child: FluxImage(
                                      imageUrl:
                                          getCustomerResponse?.user?.avatar ??
                                              "",
                                    )))),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ///User Name
                              Text(
                                (getCustomerResponse?.user?.username ?? ""),
                                overflow: TextOverflow.ellipsis,
                                style: FontStyleConstraint.montserratRegular16(
                                    AppColors.blackColor,
                                    fontWeight: FontWeight.w500),
                              ),
                              WidgetSpace.verticalSpace(4),

                              ///Email Id
                              Text(
                                (getCustomerResponse?.user?.email ?? ""),
                                overflow: TextOverflow.ellipsis,
                                style: FontStyleConstraint.poppinsRegular12(
                                    AppColors.blackColor,
                                    fontWeight: FontWeight.w400),
                              ),
                              WidgetSpace.verticalSpace(4),

                              ///verified
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 2),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: AppColors.slideActiveColor),
                                child: Text(
                                  StringConstraint.verified,
                                  style:
                                      FontStyleConstraint.montserratRegular10(
                                          AppColors.whiteColor,
                                          fontWeight: FontWeight.w500),
                                ),
                              ),
                              WidgetSpace.verticalSpace(10),

                              ///edit Information button
                              ButtonUI(
                                onTap: () {
                                  Navigator.pushNamed(context,
                                      RouteNameConstraint.editProfileScreen);
                                },
                                buttonName: StringConstraint.editInfo,
                                width: size.width * 0.40,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                borderRadius: BoxDecorationCustom.borderRadius4,
                                buttonColor: AppColors.blackColor,
                                textStyle:
                                    FontStyleConstraint.montserratRegular12(
                                        AppColors.whiteColor,
                                        fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          getId() == ""
              ? const SizedBox.shrink()
              : WidgetSpace.verticalSpace(2),
          getId() == ""
              ? const SizedBox.shrink() :  const Divider(
            color: AppColors.borderColors,
            thickness: 1.2,
          ),

          ///my order
          getId() == ""
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: (){
                      Navigator.pushNamed(
                          context, RouteNameConstraint.myOrderScreen);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(StringConstraint.myOrders,
                            style: FontStyleConstraint.montserratRegular11(
                                AppColors.profileText,
                                fontWeight: FontWeight.w500)),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.borderColor,
                          size: 20,
                        )
                      ],
                    ),
                  ),
                ),
          getId() == ""
              ? const SizedBox.shrink()
              : const Divider(
            color: AppColors.borderColors,
            thickness: 1.2,
          ),

          ///my information
          getId() == ""
              ? const SizedBox.shrink()
              : Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: (){
                Navigator.pushNamed(context,
                    RouteNameConstraint.editProfileScreen);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(StringConstraint.myInfo,
                      style: FontStyleConstraint.montserratRegular11(
                          AppColors.profileText,
                          fontWeight: FontWeight.w500)),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.borderColor,
                    size: 20,
                  )
                ],
              ),
            ),
          ),
          const Divider(
            color: AppColors.borderColors,
            thickness: 1.2,
          ),

          ///WishList
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: (){
                Navigator.pushNamed(
                    context, RouteNameConstraint.wishListScreen);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("WishList",
                      style: FontStyleConstraint.montserratRegular11(
                          AppColors.profileText,
                          fontWeight: FontWeight.w500)),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: AppColors.borderColor,
                    size: 20,
                  )
                ],
              ),
            ),
          ),
          const Divider(
            color: AppColors.borderColors,
            thickness: 1.2,
          ),

          ///shipping address
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Text(StringConstraint.address,style: FontStyleConstraint.montserratRegular11(AppColors.profileText,fontWeight: FontWeight.w500)),
          //       Icon(Icons.arrow_forward_ios,color: AppColors.borderColor,size: 20,)
          //     ],),
          //
          // ),
          // Divider(
          //   color: AppColors.borderColors,
          //   thickness: 1.2,
          // ),
          ///setting
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Text(StringConstraint.setting,style: FontStyleConstraint.montserratRegular11(AppColors.profileText,fontWeight: FontWeight.w500)),
          //       Icon(Icons.arrow_forward_ios,color: AppColors.borderColor,size: 20,)
          //     ],),
          //
          // ),
          // Divider(
          //   color: AppColors.borderColors,
          //   thickness: 1.2,
          // ),
          ///notification
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Text(StringConstraint.notification,style: FontStyleConstraint.montserratRegular11(AppColors.profileText,fontWeight: FontWeight.w500)),
          //       Switch(
          //
          //         value: switchValue,
          //         onChanged: (value) {
          //           setState(() {
          //             switchValue = value;
          //           });
          //         },
          //       ),                    ],),
          //
          // ),
          // Divider(
          //   color: AppColors.borderColors,
          //   thickness: 1.2,
          // ),
          WidgetSpace.verticalSpace(10),

          ButtonUI(
            onTap: () async {
              if (getId() == "") {
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                        builder: (context) => const SignInScreen()),
                    (route) => false);
              } else {
                if (SharedPref.localStorage
                        .getBool(SharedPrefConstraint.googleLogin) ==
                    true) {
                  await FirebaseAuth.instance.signOut();
                }
                GlobalList.wishlist.clear();
                SharedPref.localStorage.clear();
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                        builder: (context) => const SignInScreen()),
                    (route) => false);
              }
            },
            buttonName: getId() == ""
                ? StringConstraint.logIn
                : StringConstraint.logOut,
            width: 90,
            padding: const EdgeInsets.symmetric(vertical: 8),
            borderRadius: BoxDecorationCustom.borderRadius4,
            buttonColor: AppColors.blackColor,
            textStyle: FontStyleConstraint.montserratRegular12(
                AppColors.whiteColor,
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
