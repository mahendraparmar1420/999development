import 'package:flutter/material.dart';
import 'package:image/image.dart';
import 'package:treak_and_trail/API/State/bloc/state_bloc.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Constraints/route_constraint.dart';
import 'package:treak_and_trail/Database/model/address_view_model.dart';
import 'package:treak_and_trail/Screen/address/contryList_Api/countryList_bloc.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_bloc.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_resquest.dart';
import 'package:treak_and_trail/Utils/ButtonUI.dart';
import 'package:treak_and_trail/Utils/GlobalTextField.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import '../../API/State/entity/state_response.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../data/local/database_manager.dart';

class AddAddressTab extends StatefulWidget {
  final TabController? tabController;
  Function(AddressViewModel? result) refreshCallback;
  final CreateOrderRequest? createOrderRequest;



  AddAddressTab({super.key, this.tabController,required this.refreshCallback,required this.createOrderRequest});


  @override
  State<AddAddressTab> createState() => _AddAddressTabState();
}

class _AddAddressTabState extends State<AddAddressTab> {

  GlobalKey<FormState> formField = GlobalKey();

  ///controller
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneNumberContoller = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController apartmentController = TextEditingController();
  TextEditingController blockController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();

  AddressViewModel address = AddressViewModel();
  CountyListBloc countyListBloc = CountyListBloc();
  CreateOrderBloc createOrderBloc=CreateOrderBloc();

  StateBloc stateBloc = StateBloc();
  List<States> stateList = [];

  getExistAddress(int index) async {

    bool? isexit = await DatabaseManager.getAddressById(
        int.parse("${address.id}"));
    if (isexit) {
        DatabaseManager.updateAddress(1,
            firstNameController.text,
            lastNameController.text,
            phoneNumberContoller.text,
            emailController.text,
            cityController.text,
            apartmentController.text,
            blockController.text,
            streetNameController.text,
            zipCodeController.text);
      setState(() {});
    } else {
      // newProduct[index].productQuantity = 1;
      setState(() {});
    }
  }


  @override
  void initState() {
    // countyListBloc.CountyListDS();
    stateBloc.shopDs();
    stateListener();
    // TODO: implement initState
    super.initState();
  }

  stateListener(){
    stateBloc.shopState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          print(value.data!.states!.length);
          stateList = value.data!.states!;
        });
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }

  States selectedCountry = States();

  @override
  Widget build(BuildContext context) {
    print(stateList.length);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Form(
          key: formField,
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpace.verticalSpace(10),

                ///address text
                Text(StringConstraint.addAddress,
                    style: FontStyleConstraint.montserratRegular14(
                        AppColors.textSpanMain,
                        fontWeight: FontWeight.w600)),
                WidgetSpace.verticalSpace(10),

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

                ///last name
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

                ///phone number
                GlobalTextField(
                  controller: phoneNumberContoller,
                  textInputType: TextInputType.number,
                  labeltext: HintStringConstraint.mobileNumber,
                  validator: (value) {
                    
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.mobileNum;
                    }
                    return null;
                  },
                ),

                ///emial
                GlobalTextField(
                  controller: emailController,
                  textInputType: TextInputType.emailAddress,
                  labeltext: HintStringConstraint.email,
                  validator: (value) {
                    final RegExp emailValidator = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.entreEmail;
                    } else if (!emailValidator.hasMatch(value)) {
                      return ErrorStringConstraint.validEmail;
                    }
                    return null;
                  },
                ),
                WidgetSpace.verticalSpace(10),

                ///select address button
                ButtonUI(
                    onTap: () {

                      // DatabaseManager.updateAddress(value., firstName, lastName, mobileNumber, emailAddress, city, apartment, block, streetName, zipcode)

                      Navigator.pushNamed(context, RouteNameConstraint.saveAddressScreen).then((value) {




                        if(value != null && value is AddressViewModel ){
                          print("id -----> ${value.id}");
                          firstNameController.text = value.firstName.toString();
                          lastNameController.text = value.lastName.toString();
                          phoneNumberContoller.text = value.mobileNumber.toString();
                          emailController.text = value.emailAddress.toString();
                          cityController.text = value.city.toString();
                          apartmentController.text = value.apartment.toString();
                          blockController.text = value.block.toString();
                          streetNameController.text = value.streetName.toString();
                          zipCodeController.text = value.zipcode.toString();
                          address = value;
                        }
                      });
                    },
                    width: size.width,
                    buttonName: StringConstraint.selectAddress,
                    borderRadius: BorderRadius.circular(8),
                    textStyle: FontStyleConstraint.montserratRegular15(
                        AppColors.whiteColor,
                        fontWeight: FontWeight.w600),
                    buttonColor: AppColors.slideActiveColor),
                WidgetSpace.verticalSpace(10),

                ///country text
                Text(StringConstraint.country,
                    style: FontStyleConstraint.montserratRegular10(
                        AppColors.addMinusColor)),

                ///australia text
                Text(StringConstraint.australia,
                    style: FontStyleConstraint.montserratRegular13(
                        AppColors.blackColor,
                        fontWeight: FontWeight.w600)),

                ///state select dropdown
                Container(
                  padding: const EdgeInsets.only(bottom: 4.0, top: 4),
                  child: DropdownButtonFormField<States>(
                    value: selectedCountry.name == null ? null : selectedCountry,
                    elevation: 0,
                    isDense: true,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: InputDecoration(
                        contentPadding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                        isDense: true,
                        errorStyle: FontStyleConstraint.montserratRegular10(
                            AppColors.blackColor)),
                    hint: Text(
                      "Select State",
                      style: FontStyleConstraint.montserratRegular14(
                          AppColors.blackColor),
                    ),
                    validator: (value) {
                      if (selectedCountry.name == null) {
                        return ErrorStringConstraint.selectState;
                      }
                      return null;
                    },
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.blackColor,
                    ),
                    items: stateList.map<DropdownMenuItem<States>>((States items) {
                      return DropdownMenuItem(
                        value: items,
                        child: Text(
                          overflow: TextOverflow.ellipsis,
                          items.name ?? "",
                          style: FontStyleConstraint.montserratRegular10(
                              AppColors.blackColor),
                        ),
                      );
                    }).toList(),
                    onChanged: (States? newValue) {
                      setState(() {
                        selectedCountry = newValue!;
                      });
                    },
                  ),
                ),

                ///city
                GlobalTextField(
                  controller: cityController,
                  textInputType: TextInputType.text,
                  labeltext: HintStringConstraint.city,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.city;
                    }
                    return null;
                  },
                ),

                ///apartment
                GlobalTextField(
                  controller: apartmentController,
                  textInputType: TextInputType.text,
                  labeltext: HintStringConstraint.apartment,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.apartment;
                    }
                    return null;
                  },
                ),

                ///block
                GlobalTextField(
                  controller: blockController,
                  textInputType: TextInputType.text,
                  labeltext: HintStringConstraint.block,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.block;
                    }
                    return null;
                  },
                ),

                ///streetname
                GlobalTextField(
                  controller: streetNameController,
                  textInputType: TextInputType.text,
                  labeltext: HintStringConstraint.streetName,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.streetName;
                    }
                    return null;
                  },
                ),

                ///zipcode
                GlobalTextField(
                  controller: zipCodeController,
                  textInputType: TextInputType.number,
                  labeltext: HintStringConstraint.zipCode,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return ErrorStringConstraint.entreZipcode;
                    }
                    return null;
                  },
                ),
                WidgetSpace.verticalSpace(15)
              ]),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 39,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ///save address
            Flexible(
              child: ButtonUI(
                onTap: () async {
                  print("id------------>${address.id}");
                  // bool? isexit = await DatabaseManager.getAddressById(
                  //     int.parse("${address.id}"));
                  if (address.id != null) {
                    DatabaseManager.updateAddress(
                        int.parse("${address.id}"),
                        firstNameController.text,
                        lastNameController.text,
                        phoneNumberContoller.text,
                        emailController.text,
                        cityController.text,
                        apartmentController.text,
                        blockController.text,
                        streetNameController.text,
                        zipCodeController.text);
                    setState(() {});
                    showToastMessage(context: context, text: "Update Address");
                  } else {
                    address.firstName = firstNameController.text.trim().toString();
                    address.lastName = lastNameController.text.trim().toString();
                    address.mobileNumber = phoneNumberContoller.text.trim().toString();
                    address.emailAddress = emailController.text.trim().toString();
                    address.city = cityController.text.trim().toString();
                    address.apartment = apartmentController.text.trim().toString();
                    address.block = blockController.text.trim().toString();
                    address.streetName = streetNameController.text.trim().toString();
                    address.zipcode = zipCodeController.text.trim().toString();
                    address.stateCode = selectedCountry.code;
                    // address.zipcode = selectedCountry.name;
                    await DatabaseManager.addToAddress(address);
                    setState(() {});
                    showToastMessage(context: context, text: "Save Address");
                  }


                },
                  width: size.width * 0.35,
                  buttonName: StringConstraint.saveAddress,
                  borderRadius: BorderRadius.circular(8),
                  borderColor: AppColors.borderColor,
                  textStyle: FontStyleConstraint.montserratRegular12(
                      AppColors.slideActiveColor,
                      fontWeight: FontWeight.w600),
                  buttonColor: AppColors.whiteColor),
            ),

            ///go to shipping tab button
            ButtonUI(
                onTap: () {
                  if(formField.currentState!.validate() == true)
                    {
                  if (widget.tabController != null) {
                    widget.refreshCallback(address);
                    widget.tabController!.animateTo(1);
                  }
                  widget.createOrderRequest?.billing=OrderBilling(
                    firstName:firstNameController.text,
                    lastName: lastNameController.text,
                    postcode: zipCodeController.text,
                    email: emailController.text,
                    phone: phoneNumberContoller.text,
                    city: cityController.text,
                    address2: blockController.text,
                    address1: streetNameController.text,
                    state: selectedCountry.code ?? "ACT",
                    country: "AU"
                  );
                  print("Request.....${widget.createOrderRequest!.toJson()}");}
                },
                width: size.width * 0.6,
                buttonName: StringConstraint.continueToShipping,
                borderRadius: BorderRadius.circular(8),
                textStyle: FontStyleConstraint.montserratRegular12(
                    AppColors.whiteColor,
                    fontWeight: FontWeight.w600),
                buttonColor: AppColors.blackColor)
          ],
        ),
      ),
    );
  }
}
