import 'package:flutter/material.dart';

import 'package:treak_and_trail/API/Checkout/bloc/get_shipping_method_bloc.dart';
import 'package:treak_and_trail/API/Checkout/entity/get_shipping_method_request.dart';
import 'package:treak_and_trail/API/Checkout/entity/get_shipping_method_response.dart';
import 'package:treak_and_trail/API/Checkout/state/get_shipping_method_state.dart';
import 'package:html/parser.dart';

import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_bloc.dart';
import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_response.dart';
import 'package:treak_and_trail/Screen/address/shippingMethodApi/shippingList_state.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_resquest.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';

import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Database/model/address_view_model.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/custom_loader.dart';

class ShippingTab extends StatefulWidget {
  final TabController? tabController;
  AddressViewModel? addressViewModel;
  final CreateOrderRequest? createOrderRequest;


  ShippingTab({super.key, this.tabController,this.addressViewModel,required this.createOrderRequest});


  @override
  State<ShippingTab> createState() => _ShippingTabState();
}

class _ShippingTabState extends State<ShippingTab> {
  //String _selectedShippingMethod = '';
  int _selectedPaymentIndex = -1;




  // ShippingListBloc shippingListBloc =ShippingListBloc();
  // List<ShippingListResponse> shippingList = [];
  //
  GetShippingMethodBloc getShippingMethodBloc =GetShippingMethodBloc();
  GetShippingMethodRequest request = GetShippingMethodRequest();

  List<ShippingMethod> shippingList = [] ;

  List<String> description = [
    'Pay via PayPal',
    'PLAN MANAGED Participants Forward your invoice to your Plan Management Service Provider',
    'Coming Soon',
    'Credit cards accepted: Visa, Mastercard',
  ];

  /// Product List Listener
  orderListViewListener() {
    getShippingMethodBloc.shippingState.listen((value) async {
      if (value.isCompleted()) {
        if (value.data!.code == "200" && value.data!.shippingList!.isNotEmpty) {
          shippingList = value.data!.shippingList!;
        }
        if (value.isError()) {
          showToastMessage(
              text: StringConstraint.somethingWentWrong, context: context);
          print("Error..........${value.error}");
        }
      }
    });
  }


  /// Stream Builder
  Widget _OrderListWidget(Size size) =>
      StreamBuilder<GetShippingMethodState>(
        stream: getShippingMethodBloc.shippingState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Center(child: CustomLoaderOld(size: size.width * 0.2));
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return mainWidget();
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return const Text('Error occurred!');
          }
          return const Text('Loading...');
        },
      );



  @override
  void initState() {
    // TODO: implement initState
    getAll();
    print("FirstName-------->${widget.addressViewModel?.firstName}");
    super.initState();
  }

  getAll(){
    ShippingNew shipping = ShippingNew();
    shipping.firstName = widget.addressViewModel?.firstName;
    shipping.lastName = widget.addressViewModel?.lastName;
    shipping.address1 = widget.addressViewModel?.apartment;
    shipping.address2 = widget.addressViewModel?.apartment;
    shipping.company = widget.addressViewModel?.apartment;
    shipping.city = widget.addressViewModel?.city;
    shipping.state = widget.addressViewModel?.stateCode ?? "ACT";
    shipping.country = "AU";
    shipping.phone = widget.addressViewModel?.mobileNumber;
    shipping.postcode = widget.addressViewModel?.zipcode;
    shipping.mapUrl = "sdsd";
    request.shipping = shipping;
    getShippingMethodBloc.shippingDs(getShippingMethodRequest:  request);
    orderListViewListener();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpace.verticalSpace(10),
              Text(StringConstraint.shippingMethod,
                  style: FontStyleConstraint.montserratRegular14(
                      AppColors.textSpanMain,
                      fontWeight: FontWeight.w600)),
              WidgetSpace.verticalSpace(20),
              // Padding(
              //   padding: EdgeInsets.zero,
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       ///radio button
              //       RadioListTile(
              //         contentPadding: EdgeInsets.zero,
              //         title: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             Text('Express Post(ordered before 12pm)',
              //                 style: FontStyleConstraint.montserratRegular13(
              //                     AppColors.textSpanMain,
              //                     fontWeight: FontWeight.w600)),
              //             WidgetSpace.verticalSpace(5),
              //
              //             ///price of shipping method text
              //             Text('\$18.00',
              //                 style: FontStyleConstraint.montserratRegular13(
              //                     AppColors.c848484,
              //                     fontWeight: FontWeight.w400)),
              //           ],
              //         ),
              //         value: 'Express Post',
              //         groupValue: _selectedShippingMethod,
              //         onChanged: (value) {
              //           setState(() {
              //             _selectedShippingMethod = value.toString();
              //           });
              //         },
              //       ),
              //       RadioListTile(
              //         contentPadding: EdgeInsets.zero,
              //         title: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             ///shipping method name
              //             Text('Standard',
              //                 style: FontStyleConstraint.montserratRegular13(
              //                     AppColors.textSpanMain,
              //                     fontWeight: FontWeight.w600)),
              //             WidgetSpace.verticalSpace(5),
              //
              //             ///shipping method price
              //             Text('\$9.50',
              //                 style: FontStyleConstraint.montserratRegular13(
              //                     AppColors.c848484,
              //                     fontWeight: FontWeight.w400)),
              //           ],
              //         ),
              //         value: 'Standard',
              //         groupValue: _selectedShippingMethod,
              //         onChanged: (value) {
              //           setState(() {
              //             _selectedShippingMethod = value.toString();
              //           });
              //         },
              //       ),
              //     ],
              //   ),
              // ),
              _OrderListWidget(size),
              WidgetSpace.verticalSpace(15)
            ]),
      ),
      bottomNavigationBar: SizedBox(
        height: 39,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ///back to addAddress tab
            Flexible(
              child: ButtonUI(
                  onTap: () {
                    if (widget.tabController != null) {
                      widget.tabController!.animateTo(0);
                    }
                  },
                  width: size.width * 0.35,
                  buttonName: StringConstraint.goBack,
                  borderRadius: BorderRadius.circular(8),
                  borderColor: AppColors.borderColor,
                  textStyle: FontStyleConstraint.montserratRegular12(
                      AppColors.slideActiveColor,
                      fontWeight: FontWeight.w600),
                  buttonColor: AppColors.whiteColor),
            ),

            ///go to payment tab button
            ButtonUI(
                onTap: () {
                  if (widget.tabController != null && _selectedPaymentIndex >= 0) {
                    widget.tabController!.animateTo(2);
                    widget.createOrderRequest!.shippingLines = [ShippingLines(
                       methodId: shippingList[_selectedPaymentIndex].methodId,
                      methodTitle: shippingList[_selectedPaymentIndex].label,
                      total: double.parse(shippingList[_selectedPaymentIndex].cost!),
                    )];
                    print("AGO======>>>> ${widget.createOrderRequest!.shippingLines!.length}");
                    print("AGO======>>>> ${widget.createOrderRequest!.shippingLines![0].toJson()}");

                  }
                  else{
                    showToastMessage(context: context, text: StringConstraint.pleaseSelectShippingMethod);
                  }
                },
                width: size.width * 0.6,
                buttonName: StringConstraint.continueToPayment,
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

   mainWidget() {
    return Padding(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemCount: shippingList.length,
                    itemBuilder: (context, index) {
                      return RadioListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///payment name
                            Text(
                              shippingList[index].label.toString(),
                              style: FontStyleConstraint.montserratRegular13(
                                AppColors.textSpanMain,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            WidgetSpace.verticalSpace(5),
                            Text(
                              "\$${shippingList[index].cost.toString()}",
                              style: FontStyleConstraint.montserratRegular11(
                                AppColors.textSpanMain,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            WidgetSpace.verticalSpace(5),

                            ///description of payment text
                            // if (_selectedPaymentIndex == index)
                            //   Text(
                            //     shippingList[index].label.toString(),
                            //     style:
                            //     FontStyleConstraint.montserratRegular10(
                            //         AppColors.c848484,
                            //         fontWeight: FontWeight.w400),
                            //   ),
                          ],
                        ),
                        value: index,
                        groupValue: _selectedPaymentIndex,
                        onChanged: (value) {
                          setState(() {
                            _selectedPaymentIndex = value as int;
                            print(_selectedPaymentIndex);
                          });
                        },
                      );
                    },
                  ),
                ],
              ),
            );
  }
}
