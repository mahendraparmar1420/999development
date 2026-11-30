import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Database/model/address_view_model.dart';
import 'package:treak_and_trail/Screen/address/paymentTab.dart';
import 'package:treak_and_trail/Screen/address/shippingTab.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_resquest.dart';

import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/app_bar_widget.dart';
import 'addAddressTab.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen>
    with TickerProviderStateMixin {
  ///tab bar controller
  TabController? tabController;
  AddressViewModel? addressViewModel;

  CreateOrderRequest createOrderRequest=CreateOrderRequest();

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    ///initialization TabController
    tabController = TabController(
      vsync: this,
      length: 3,
    );

    ///TabController Listener
    tabController?.addListener(() {
      if (tabController!.index == 0) {
        setState(() {});
      }
      if (tabController!.index == 1) {
        setState(() {});
      }
      if (tabController!.index == 2) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///app bar
            AppBarWidget(
              appName: StringConstraint.checkOut,
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetSpace.verticalSpace(10),

                    ///Tab Bar
                    SizedBox(
                      height: 40,
                      child: TabBar(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: tabController!,
                        dividerColor: Colors.white,
                        indicatorColor: AppColors.slideActiveColor,
                        indicatorWeight: 0.1,
                        tabs: [
                          ///address
                          Text(StringConstraint.address,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),

                          ///shipping
                          Text(StringConstraint.shipping,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),

                          ///payment
                          Text(StringConstraint.payment,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ),

                    ///Tab bar view
                    Expanded(
                      child: TabBarView(
                        physics: NeverScrollableScrollPhysics(),
                        controller: tabController!,
                        children: [
                          ///AddAddressTab
                          AddAddressTab(tabController: tabController,refreshCallback: (result) {
                              if(result!=null){
                                  print("FirstName=--->${result.firstName}");
                                  setState(() {
                                    addressViewModel = result;
                                  });
                              }
                          }, createOrderRequest: createOrderRequest,),

                          ///ShippingTab
                          ShippingTab(tabController: tabController,createOrderRequest: createOrderRequest,),

                          ///Paymentab
                          PaymentTab(tabController: tabController,createOrderRequest: createOrderRequest,),
                        ],
                      ),
                    )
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
