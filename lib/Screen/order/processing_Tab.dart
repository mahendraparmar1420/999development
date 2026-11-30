import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/route_constraint.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/helper.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/global_text_span.dart';
import 'orderlist_api/orderlist_bloc.dart';
import 'orderlist_api/orderlist_response.dart';
import 'orderlist_api/orderlist_state.dart';


class ProcessingTab extends StatefulWidget {
  const ProcessingTab({super.key});

  @override
  State<ProcessingTab> createState() => _ProcessingTabState();
}

class _ProcessingTabState extends State<ProcessingTab> {


  @override
  void initState() {
    getAll();
    super.initState();
  }


  OrderListBloc orderListBloc = OrderListBloc();
  List<OrderListResponse> orderList = [];
  TextEditingController searchController = TextEditingController();
  bool showFirstAppBar = true;

  getAll() {
    orderListBloc.orderListDS("processing");
    orderListViewListener();
  }

  /// Product List Listener
  orderListViewListener() {
    orderListBloc.orderListState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          orderList = value.data ?? [];
        });
        // if (value.data!.data!.isNotEmpty) {
        //
        // }
        if (value.isError()) {
          StringConstraint.somethingWrong.showToast(context);
        }
      }
    });
  }


  /// Stream Builder
  Widget _OrderListWidget(Size size) =>
      StreamBuilder<OrderListState>(
        stream: orderListBloc.orderListState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Center(child: CustomLoaderOld(size: size.width * 0.2));
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return tabBarWidget();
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
      body: _OrderListWidget(size),
    );
  }

   tabBarWidget() {
    return ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: orderList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///Order Id & date
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ///Order Id
                              GlobalTextSpan(
                                  boldtext: StringConstraint.order,
                                  simpletext: orderList[index].orderKey.toString(),
                                  boldStyle:
                                      FontStyleConstraint.montserratRegular12(
                                          AppColors.color000000,
                                          fontWeight: FontWeight.w500),
                                  simpleStyle:
                                      FontStyleConstraint.montserratRegular12(
                                          AppColors.color000000,
                                          fontWeight: FontWeight.w500)),

                              ///date
                              Text(
                                Helper.convertISTTODateString(orderList[index].dateCreated.toString()),
                                style:
                                    FontStyleConstraint.montserratRegular12(
                                        AppColors.blackColor),
                              ),
                            ],
                          ),
                          WidgetSpace.verticalSpace(8),

                          ///Tracking number
                          GlobalTextSpan(
                              boldtext: StringConstraint.trackingNumber,
                              simpletext: " HNUAIHGEFXNI",
                              boldStyle:
                                  FontStyleConstraint.montserratRegular12(
                                      AppColors.color000000,
                                      fontWeight: FontWeight.w400),
                              simpleStyle:
                                  FontStyleConstraint.montserratRegular12(
                                      AppColors.color000000,
                                      fontWeight: FontWeight.w400)),
                          WidgetSpace.verticalSpace(8),

                          ///Quantity & Total Price
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ///Quantity
                              Text(
                                "${StringConstraint.quantity} ${orderList[index].lineItems?.length}",
                                style:
                                    FontStyleConstraint.montserratRegular12(
                                        AppColors.blackColor,
                                        fontWeight: FontWeight.w400),
                              ),
                              WidgetSpace.horizontalSpace(40),

                              ///Total Price
                              Text(
                                "${StringConstraint.totalPrice} \$${orderList[index].total.toString()}",
                                style:
                                    FontStyleConstraint.montserratRegular12(
                                        AppColors.blackColor,
                                        fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                          WidgetSpace.verticalSpace(8),

                          ///Details
                          ButtonUI(
                            onTap: () {
                              Navigator.pushNamed(context, RouteNameConstraint.oderDetailsScreen,arguments: {
                                "orderId": "${orderList[index].id}"
                              });
                            },
                            width: 100,
                            borderRadius: BoxDecorationCustom.borderRadius6,
                            textStyle:
                                FontStyleConstraint.montserratRegular14(
                                    AppColors.whiteColor,
                                    fontWeight: FontWeight.w400),
                            buttonColor: AppColors.slideActiveColor,
                            buttonName: StringConstraint.detail,
                            padding: const EdgeInsets.symmetric(vertical: 2),
                          ),
                        ],
                      ),
                    ),
                  ]),
                )
              ],
            ),
          );
        });
  }
}
