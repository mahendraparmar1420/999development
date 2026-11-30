
import 'package:flutter/material.dart';
import '../../Constraints/color_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Database/model/address_view_model.dart';
import '../../Utils/app_bar_widget.dart';
import '../../data/local/database_manager.dart';

class SaveAddressScreen extends StatefulWidget {
  const SaveAddressScreen({super.key});

  @override
  State<SaveAddressScreen> createState() => _SaveAddressScreenState();
}

class _SaveAddressScreenState extends State<SaveAddressScreen> {

  //
  List<AddressViewModel> saveAddressList = [];


  ///save Address
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  print("save address${saveAddressList}");
    print("Address lenght---->${saveAddressList.length}");

    getCartListData();
    getAddressListData();
    setState(() {});
  }

  getAddressListData() async {
    saveAddressList = await DatabaseManager.getSaveAddressList();
    setState(() {
      saveAddressList;
    });
  }

  getCartListData() async {
    saveAddressList = await DatabaseManager.getSaveAddressList();
    setState(() {
      saveAddressList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,

      body:SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            AppBarWidget(
              appName:  StringConstraint.saveAddress,
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: BouncingScrollPhysics(),
                    itemCount: saveAddressList.length,
                    itemBuilder: (context, index) {
                      return
                        Card(
                        margin: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context,saveAddressList[index]);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                  Container(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ///first name
                                        buildRichText(
                                            title: "first name",
                                            subTitle: saveAddressList[index].firstName),
                                        ///last name
                                        buildRichText(
                                            title: "last name",
                                            subTitle: saveAddressList[index].lastName),
                                        ///mobile number
                                        buildRichText(
                                            title: "mobile number",
                                            subTitle: saveAddressList[index].mobileNumber),
                                        ///email
                                        buildRichText(
                                            title: StringConstraint.email,
                                            subTitle: saveAddressList[index].emailAddress),
                                        // ///state
                                        // buildRichText(
                                        //     title: "state",
                                        //     subTitle: addressList[index].),
                                        ///city
                                        buildRichText(
                                            title: "city",
                                            subTitle: saveAddressList[index].city),
                                        ///apartment
                                        buildRichText(
                                            title: "apartment",
                                            subTitle: saveAddressList[index].apartment),
                                        ///block
                                        buildRichText(
                                            title: "block",
                                            subTitle: saveAddressList[index].block),
                                        ///street name
                                        buildRichText(
                                            title: "streetname",
                                            subTitle: saveAddressList[index].streetName),
                                        ///zipcode
                                        buildRichText(
                                            title: "zipcode",
                                            subTitle: saveAddressList[index].zipcode),

                                      ],

                                    ),
                                  ),

                                  ///Close
                                  SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: FloatingActionButton(
                                      onPressed: () {
                                        setState(() {
                                          saveAddressList.remove(saveAddressList[index]);
                                          DatabaseManager.removeAddress(saveAddressList[index].id ?? 1);
                                          getCartListData();
                                        });
                                      },
                                      elevation: 3,
                                      backgroundColor: AppColors.whiteColor,
                                      child: const Icon(
                                        Icons.close,
                                        color: AppColors.blackColor,
                                      ),
                                    ),
                                  ),


                                ],)





                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRichText({String? title, String? subTitle}) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
              text: title ?? "",
              style: FontStyleConstraint.montserratRegular14(AppColors.blackColor,fontWeight: FontWeight.w500)),
          TextSpan(
              text: ":  ",
              style: FontStyleConstraint.montserratRegular14(AppColors.blackColor,fontWeight: FontWeight.w500)),
          TextSpan(
              text: subTitle ?? "",
              style: FontStyleConstraint.montserratRegular14(AppColors.blackColor,fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
