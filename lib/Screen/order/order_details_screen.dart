import 'package:flutter/material.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';

import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/app_bar_widget.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/order_tracking_delivered.dart';
import 'orderDetails_api/orderdetail_bloc.dart';
import 'orderDetails_api/orderdetail_response.dart';
import 'orderDetails_api/orderdetail_state.dart';

class OrderDetailsScreen extends StatefulWidget {
 final String orderId;
  const OrderDetailsScreen(this.orderId, {super.key});

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  bool backPress = false;

  @override
  void initState() {
    getAll();
    super.initState();
  }

  OrderDetailBloc orderDetailBloc = OrderDetailBloc();
  OrderDetailsResponse? orderDetail = null;

  bool showFirstAppBar = true;

  getAll() {
    orderDetailBloc.OrderDetailDS(widget.orderId ?? "");
    orderListViewListener();
  }

  /// Product List Listener
  orderListViewListener() {
    orderDetailBloc.orderDetailState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          orderDetail = value.data ?? OrderDetailsResponse();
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
  Widget _OrderDetailWidget(Size size) => StreamBuilder<OrderDetailState>(
        stream: orderDetailBloc.orderDetailState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Padding(
              padding: const EdgeInsets.only(top: 250),
              child: CustomLoaderOld(size: size.width * 0.2),
            );
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return orderDetailsWidget(context, size);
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
            AppBarWidget(
              appName: "Order Details",
              icon: Icons.arrow_back,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            _OrderDetailWidget(size),
          ],
        ),
      ),
    );
  }

  orderDetailsWidget(BuildContext context, Size size) {
    print(
        "ImageUrlll---------------------------->${orderDetail?.lineItems?[0].image?.src ?? ""}");
    print(
        "ImageUrlll---------------------------->${orderDetail?.lineItems?[0].image?.id ?? ""}");
    print(
        "ImageUrlll---------------------------->${orderDetail?.lineItems?.length.toString()}");

    var total = double.parse(orderDetail!.total.toString());
    var shippingtotal = double.parse(orderDetail!.shippingTotal.toString());
    double subtotal = total - shippingtotal;
    print(subtotal);


    return Expanded(

      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpace.verticalSpace(12),
            ///My Order ID
            Padding(
              padding:  const EdgeInsets.all(5.0),
              child: Text("Order ${orderDetail?.orderKey.toString()}"),
            ),
            WidgetSpace.verticalSpace(10),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child:
              ListView.builder(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: orderDetail?.lineItems?.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ///product image, name, QTY
                      SizedBox(
                        height: 80,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ///Image
                            AspectRatio(
                              aspectRatio: 4 / 3,
                              child: ViewImage(url:
                                // "https://999automotive.com.au/wp-content/uploads/2023/04/330792010_8902309063145010_697183858733175140_n.jpg",
                                orderDetail?.lineItems?[index].image?.src.toString() ??
                                    "",
                                // fit: BoxFit.fill,
                              ),
                              /* CachedNetworkImage(
                                  imageUrl: "http://via.placeholder.com/350x150",
                                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                                      CircularProgressIndicator(value: downloadProgress.progress),
                                  errorWidget: (context, url, error) => Icon(Icons.error),
                                ),*/
                            ),

                            ///product name & QTY
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, bottom: 7, top: 4),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ///Product name
                                  SizedBox(
                                    // color: Colors.red,
                                    height: 40,
                                    width: size.width * 0.65,
                                    child: Text(
                                      orderDetail!.lineItems![index].name.toString(),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: FontStyleConstraint.montserratRegular14(
                                          AppColors.blackColor),
                                    ),
                                  ),
                                  const Spacer(),

                                  ///product QTY
                                  Text(
                                    "QTY: ${orderDetail!.lineItems?[index].quantity.toString()}",
                                    overflow: TextOverflow.ellipsis,
                                    style: FontStyleConstraint.montserratRegular14(
                                        AppColors.blackColor),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      WidgetSpace.verticalSpace(8),

                      ///product Price
                      Container(
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BoxDecorationCustom.borderRadius6,
                          // color: AppColors.slideActiveColor.withOpacity(0.5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ///divider
                                // Container(
                                //   width: 10,
                                //   decoration: BoxDecoration(
                                //     borderRadius: BoxDecorationCustom.borderRadius4,
                                //     color: AppColors.buttonColor,
                                //   ),
                                // ),
                                WidgetSpace.horizontalSpace(8),

                                ///item total
                                Text(
                                  "Item total:",
                                  overflow: TextOverflow.ellipsis,
                                  style: FontStyleConstraint.montserratRegular14(
                                      AppColors.blackColor),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                ///Product Price
                                Text(
                                  "${orderDetail?.lineItems![index].total}",
                                  overflow: TextOverflow.ellipsis,
                                  style: FontStyleConstraint.montserratRegular14(
                                      AppColors.blackColor),
                                ),
                                WidgetSpace.horizontalSpace(8),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Divider(color: Colors.black26,),
                      WidgetSpace.verticalSpace(8),


                    ],
                  );
                },
              ),

            ),
            ///Bill summary
            Container(
              margin: const EdgeInsets.all(2),
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BoxDecorationCustom.borderRadius6,
                // color: AppColors.slideActiveColor.withOpacity(0.5),
              ),
              child: Column(
                children: [
                  ///Product Method
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Product Method
                      Flexible(
                        child: Text(
                          "Payment Method",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.montserratRegular14(
                              AppColors.blackColor),
                        ),
                      ),

                      ///Payment method name
                      Flexible(
                        child: Text(
                          orderDetail!.paymentMethodTitle.toString(),
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium12(
                              AppColors.blackColor),
                        ),
                      ),
                    ],
                  ),

                  ///Shipping Method
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     ///Shipping Method
                  //     Flexible(
                  //       child: Text(
                  //         "Shipping Method",
                  //         overflow: TextOverflow.ellipsis,
                  //         style: FontStyleConstraint.montserratRegular14(
                  //             AppColors.blackColor),
                  //       ),
                  //     ),
                  //
                  //     ///shipping method name
                  //     Flexible(
                  //       child: Text(
                  //         "Standard",
                  //         overflow: TextOverflow.ellipsis,
                  //         style: FontStyleConstraint.poppinsMedium12(
                  //             AppColors.blackColor),
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  ///Shipping
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Shipping
                      Flexible(
                        child: Text(
                          "Shipping",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.montserratRegular14(
                              AppColors.blackColor),
                        ),
                      ),

                      ///shipping method name
                      Flexible(
                        child: Text(
                          "\$${orderDetail?.shippingTotal.toString()}",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium12(
                              AppColors.blackColor),
                        ),
                      ),
                    ],
                  ),

                  ///SubTotal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Sub Total
                      Flexible(
                        child: Text(
                          "Subtotal",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.montserratRegular14(
                              AppColors.blackColor),
                        ),
                      ),

                      ///price
                      Flexible(
                        child: Text(
                          "\$$subtotal ",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium12(
                              AppColors.blackColor),
                        ),
                      ),
                    ],
                  ),

                  ///Total tax
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Total tax
                      Flexible(
                        child: Text(
                          "Total tax",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.montserratRegular14(
                              AppColors.blackColor),
                        ),
                      ),

                      ///price
                      Flexible(
                        child: Text(
                          "\$${orderDetail!.lineItems?[0].totalTax}",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium12(
                              AppColors.blackColor),
                        ),
                      ),
                    ],
                  ),

                  ///divider
                  Divider(
                    color: AppColors.blackColor.withOpacity(0.3),
                    thickness: 1,
                    height: 10,
                  ),

                  ///Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Total
                      Flexible(
                        child: Text(
                          "Total",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium14(
                              AppColors.blackColor),
                        ),
                      ),

                      ///price
                      Flexible(
                        child: Text(
                          "\$${orderDetail?.total.toString()}",
                          overflow: TextOverflow.ellipsis,
                          style: FontStyleConstraint.poppinsMedium12(
                              AppColors.blackColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            WidgetSpace.verticalSpace(15),

            ///Status
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text(
                "Status",
                style: FontStyleConstraint.montserratRegular14(
                    AppColors.blackColor,
                    fontWeight: FontWeight.w600),
              ),
            ),
            WidgetSpace.verticalSpace(10),
            Container(
                padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.01,
                    horizontal: size.width * 0.03),
                decoration: BoxDecoration(
                  borderRadius: BoxDecorationCustom.borderRadius6,
                  // color: AppColors.slideActiveColor.withOpacity(0.5),
                ),
                child: OrderTrackerDelivered(
                  status: DeliveredStatus.pending,
                  activeColor: Colors.green,
                  inActiveColor: Colors.grey[300],
                  headingDateTextStyle:
                  FontStyleConstraint.montserratRegular14(
                      AppColors.blackColor),
                  headingTitleStyle:
                  FontStyleConstraint.montserratRegular14(
                      AppColors.blackColor),
                )),
          ],
        ),
      ),
    );

  }
}
