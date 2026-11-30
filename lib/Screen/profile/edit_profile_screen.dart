import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Profile/Customer/entity/update_customer_request.dart';
import 'dart:io';
import 'dart:convert';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/route_constraint.dart';
import 'package:treak_and_trail/Screen/profile/myInformation_Api/myInformation_state.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_bloc.dart';
import 'package:treak_and_trail/Screen/profile/updateProfile_Api/updateProfile_response.dart';
import 'package:treak_and_trail/Utils/GlobalTextField.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/getUserImage.dart';
import '../../API/Profile/Customer/bloc/Get_customer_bloc.dart';
import '../../API/Profile/Customer/entity/Get_customer_response.dart';
import '../../API/Profile/Customer/state/Get_customer_state.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/shared_prefrence_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import '../../Utils/app_bar_widget.dart';
import '../../Utils/bottomsheet_header.dart';
import '../../Utils/custom_loader.dart';
import '../../main.dart';
import 'fluxImage.dart';
import 'myInformation_Api/myInformation_bloc.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  GetCustomerBloc getCustomerBloc = GetCustomerBloc();
  GetCustomerResponse? getCustomerResponse = null;
  UpdateProfileBloc updateProfileBloc = UpdateProfileBloc();
  MyInformationBloc myInformationBloc = MyInformationBloc();
  UpdateProfileResponse? myInformation = null;

  /// Text Editing Controllers
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController blockNameController = TextEditingController();
  TextEditingController cityNameController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController zipController = TextEditingController();
  TextEditingController apartmentController = TextEditingController();

  File? coverPhoto;

  @override
  void initState() {
    // TODO: implement initState
    getAll();

    super.initState();
  }

  getAll() {
    getCustomerBloc.customerDs(
        token:
            "${SharedPref.localStorage.getString(SharedPrefConstraint.cookie)}");
    myInformationViewListener();
    profileUpdateListener();
  }

  myInformationViewListener() {
    getCustomerBloc.customerState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          getCustomerResponse = value.data;
        });
        if (getCustomerResponse?.user != null) {
          firstNameController.text =
              (getCustomerResponse?.user?.firstname ?? "");
          lastNameController.text = (getCustomerResponse?.user?.lastname ?? "");
          displayNameController.text =
              (getCustomerResponse!.user!.displayname ?? "");
          if (getCustomerResponse!.user!.shipping != null) {
            streetNameController.text =
                (getCustomerResponse!.user!.shipping!.address1 ?? "");
            blockNameController.text =
                (getCustomerResponse!.user!.shipping!.address2 ?? "");
            cityNameController.text =
                (getCustomerResponse!.user!.shipping!.city ?? "");
            stateController.text =
                (getCustomerResponse!.user!.shipping!.state ?? "");
            countryController.text =
                (getCustomerResponse!.user!.shipping!.country ?? "");
            zipController.text =
                (getCustomerResponse!.user!.shipping!.postcode ?? "");
            apartmentController.text =
                (getCustomerResponse!.user!.shipping!.company ?? "");
          }
        }
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
      }
    });
  }

  profileUpdateListener() {
    updateProfileBloc.updateProfileState.listen((value) async {
      if (value.isCompleted()) {
        Navigator.pushNamedAndRemoveUntil(context, RouteNameConstraint.bottomNavigationBar, (route) => false);
      }
      if (value.isError()) {
        StringConstraint.somethingWrong.showToast(context);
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
            return myInformationWidget(size);
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return const Text('Error occurred!');
          }
          return const Text('Loading...');
        },
      );



  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            /// App Bar
            AppBarWidget(
              appName: "Edit Profile",
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _MyInformationWidget(size),
          ],
        ),
      ),
    );
  }

  myInformationWidget(Size size) {
    return Expanded(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [

                    Center(
                      child: ClipOval(
                        child: SizedBox(
                          height: 130,
                          width: 130,
                          child: FluxImage(imageUrl: coverPhoto == null ? getCustomerResponse!.user!.avatar ?? "" : coverPhoto!.path),
                        ),
                      ),
                    ),

                    InkWell(
                      onTap: ()async{
                       File a = await ImageUtils().getImage(imageSource: ImageSource.gallery, square: false);
                       if(a.path != "" )
                         {
                           coverPhoto = a;
                         }
                       setState(() {

                       });
                      },
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 100,left: 80),
                          child: Container(decoration: const BoxDecoration(
                            color: AppColors.slideActiveColor,
                            shape: BoxShape.circle
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(5.0),
                            child: Icon(Icons.edit_outlined,color: Colors.white),
                          ),
                          ),
                        ),
                      ),
                    )

                  ],
                ),
              ),
              WidgetSpace.verticalSpace(5),

              Center(
                child: Text(
                  StringConstraint.changePhoto,
                  overflow: TextOverflow.ellipsis,
                  style: FontStyleConstraint.poppinsRegular9(AppColors.black50,
                      fontWeight: FontWeight.w500),
                ),
              ),
              WidgetSpace.verticalSpace(5),

              ///User Name
              Center(
                child: Text(
                  (getCustomerResponse?.user?.username ?? ""),
                  overflow: TextOverflow.ellipsis,
                  style: FontStyleConstraint.montserratRegular16(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w500),
                ),
              ),
              WidgetSpace.verticalSpace(2),

              ///Email Id
              Center(
                child: Text(
                  (getCustomerResponse?.user?.email ?? ""),
                  overflow: TextOverflow.ellipsis,
                  style: FontStyleConstraint.poppinsRegular12(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w400),
                ),
              ),

              ///Divider
              const Divider(
                color: AppColors.borderColor,
                thickness: 1,
              ),

              /// User Information
              Padding(
                padding: const EdgeInsets.only(left: 4.0, bottom: 8),
                child: Text(
                  StringConstraint.userInformation,
                  overflow: TextOverflow.ellipsis,
                  style: FontStyleConstraint.poppinsRegular15(
                      AppColors.slideActiveColor,
                      fontWeight: FontWeight.w600),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///first name
                    Text(
                      HintStringConstraint.firstName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///first name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: firstNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///last name
                    Text(
                      HintStringConstraint.lastName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///last name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: lastNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///display name
                    Text(
                      HintStringConstraint.displayName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///Display name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: displayNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///Street name
                    Text(
                      HintStringConstraint.streetName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///Street name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: streetNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///Block name
                    Text(
                      HintStringConstraint.block,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///Block name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: blockNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///City name
                    Text(
                      HintStringConstraint.city,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///City name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: cityNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///City name
                    Text(
                      HintStringConstraint.city,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///City name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: cityNameController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///state name
                    Text(
                      HintStringConstraint.stateName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///state name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: stateController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///Country name
                    Text(
                      HintStringConstraint.countryName,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///Country name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: countryController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///Zip Code name
                    Text(
                      HintStringConstraint.zipCode,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///Zip Code name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: zipController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),

                    ///Apartment Code name
                    Text(
                      HintStringConstraint.apartment,
                      overflow: TextOverflow.ellipsis,
                      style: FontStyleConstraint.poppinsRegular15(
                          AppColors.color7F7F7F,
                          fontWeight: FontWeight.w500),
                    ),

                    ///apartment name textfield
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: GlobalTextField(
                        controller: apartmentController,
                        textInputType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return ErrorStringConstraint.firstName;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),

              WidgetSpace.verticalSpace(30),

              Center(
                child: ButtonUI(
                    onTap: () async {
                      UpdateProfileRequest updateProfileRequest =
                          UpdateProfileRequest();
                      updateProfileRequest.firstName =
                          firstNameController.text.toString();
                      updateProfileRequest.lastName =
                          lastNameController.text.toString();
                      updateProfileRequest.displayName =
                          displayNameController.text.toString();
                      updateProfileRequest.shippingAddress1 =
                          streetNameController.text.toString();
                      updateProfileRequest.shippingAddress2 =
                          blockNameController.text.toString();
                      updateProfileRequest.shippingCompany =
                          apartmentController.text.toString();
                      updateProfileRequest.shippingCity =
                          cityNameController.text.toString();
                      updateProfileRequest.shippingCountry =
                          countryController.text.toString();
                      updateProfileRequest.shippingState =
                          stateController.text.toString();
                      updateProfileRequest.shippingPostcode =
                          zipController.text.toString();
                      if(coverPhoto != null) {
                        List<int> imageBytes = await coverPhoto!.readAsBytes();
                        String base64Image = base64Encode(
                            Uint8List.fromList(imageBytes));
                        updateProfileRequest.avatar = base64Image;
                        updateProfileRequest.updatePicture = true;
                      }
                      updateProfileBloc.UpdateProfileDS(
                          updateProfileRequest: updateProfileRequest);
                      getAll();
                    },
                    width: 100,
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    buttonName: StringConstraint.save,
                    borderRadius: BorderRadius.circular(8),
                    textStyle: FontStyleConstraint.montserratRegular14(
                        AppColors.whiteColor,
                        fontWeight: FontWeight.w400),
                    buttonColor: AppColors.slideActiveColor),
              )
            ],
          ),
        ),
      ),
    );
  }

  // chooseFromGalleryOrCamera() {
  //   return showModalBottomSheet(
  //       backgroundColor: Colors.transparent,
  //       context: context,
  //       isScrollControlled: true,
  //       builder: (context) {
  //         Size size = MediaQuery.of(context).size;
  //         return StatefulBuilder(
  //             builder: (BuildContext context, StateSetter setState) {
  //           return Container(
  //             height: size.height * 0.23,
  //             decoration: BoxDecoration(
  //                 color: Colors.grey.shade200,
  //                 borderRadius: const BorderRadius.only(
  //                     topRight: Radius.circular(15),
  //                     topLeft: Radius.circular(15))),
  //             child: SingleChildScrollView(
  //               physics: const NeverScrollableScrollPhysics(),
  //               child: Column(
  //                 children: [
  //                   BottomSheetHeader(
  //                     text: StringConstraint.chooseFrom,
  //                     size: size,
  //                     onTap: () {
  //                       Navigator.pop(context);
  //                     },
  //                     showFilterIcon: false,
  //                   ),
  //                   Container(
  //                     height: size.height,
  //                     width: size.width,
  //                     color: Colors.white,
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         InkWell(
  //                           onTap: () {
  //                             addImageFunction(0);
  //                             Navigator.pop(context);
  //                           },
  //                           child: SizedBox(
  //                             height: size.height * 0.05,
  //                             width: size.width * 0.4,
  //                             child: ListTile(
  //                               title: Icon(
  //                                 Icons.photo_outlined,
  //                                 size: size.width * 0.075,
  //                                 color: Colors.black,
  //                               ),
  //                               trailing: Text(
  //                                 StringConstraint.gallery,
  //                                 // style: GlobalFontStyle.productPriceFontStyle(context),
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                         SizedBox(
  //                           height: size.height * 0.01,
  //                         ),
  //                         InkWell(
  //                           onTap: () {
  //                             addImageFunction(1);
  //                             Navigator.pop(context);
  //                           },
  //                           child: SizedBox(
  //                             height: size.height * 0.05,
  //                             width: size.width * 0.4,
  //                             child: ListTile(
  //                               title: Icon(Icons.camera_alt_outlined,
  //                                   size: size.width * 0.075,
  //                                   color: Colors.black),
  //                               trailing: Text(
  //                                 StringConstraint.camera,
  //                                 // style: GlobalFontStyle.productPriceFontStyle(context)
  //                               ),
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   )
  //                 ],
  //               ),
  //             ),
  //           );
  //         });
  //       });
  // }

  // getUserSelectedImage(ImageSource imageSource) async {
  //   try {
  //     final ImagePicker picker = ImagePicker();
  //     final pickedFile =
  //         await picker.pickImage(source: imageSource, imageQuality: 20);
  //     File file = File(pickedFile!.path);
  //     final bytes = file.readAsBytesSync().lengthInBytes;
  //     final kb = bytes / 1024;
  //     final mb = kb / 1024;
  //     if (mb < 10.00) {
  //       CroppedFile? croppedFile = await ImageCropper().cropImage(
  //         sourcePath: pickedFile.path,
  //         compressFormat: ImageCompressFormat.png,
  //         cropStyle: CropStyle.rectangle,
  //         aspectRatioPresets: [
  //           CropAspectRatioPreset.square,
  //           CropAspectRatioPreset.ratio3x2,
  //           CropAspectRatioPreset.original,
  //           CropAspectRatioPreset.ratio4x3,
  //           CropAspectRatioPreset.ratio16x9
  //         ],
  //         uiSettings: [
  //           AndroidUiSettings(
  //               toolbarTitle: 'Crop Your Image',
  //               toolbarWidgetColor: Colors.black,
  //               // toolbarColor: ColorConstraint.appSecondaryColor,
  //               initAspectRatio: CropAspectRatioPreset.ratio16x9),
  //           IOSUiSettings(
  //             title: 'Crop Your Image',
  //           )
  //         ],
  //       );
  //       return croppedFile;
  //     } else {
  //       setState(() {
  //         imageSizeError = true;
  //       });
  //       //print('Your Image is too large, Maximum allowed size is 10 MB');
  //     }
  //   } catch (e) {
  //     setState(() {
  //       imageSizeError = false;
  //     });
  //     debugPrint(e.toString());
  //   }
  // }
  //
  // addImageFunction(int i) async {
  //   try {
  //     if (i == 0) {
  //       CroppedFile imageData = await getUserSelectedImage(ImageSource.gallery);
  //       // ignore: unnecessary_null_comparison
  //       if (imageData != null) {
  //         setState(() {
  //           coverPhoto = imageData;
  //         });
  //       } else {}
  //     } else if (i == 1) {
  //       CroppedFile imageData = await getUserSelectedImage(ImageSource.camera);
  //       // ignore: unnecessary_null_comparison
  //       if (imageData != null) {
  //         setState(() {
  //           coverPhoto = imageData;
  //         });
  //       } else {}
  //     }
  //   } catch (e) {
  //     //print("Something Went Wrong");
  //   }
  // }
}
