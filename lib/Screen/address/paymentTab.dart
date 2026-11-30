
import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Checkout/bloc/get_payment_method_bloc.dart';
import 'package:treak_and_trail/API/Checkout/state/get_payment_method_state.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/get_user_data.dart';
import 'package:treak_and_trail/Constraints/rest_constants.dart';
import 'package:treak_and_trail/Screen/address/webviewCheckout.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_bloc.dart';
import 'package:treak_and_trail/Screen/order/Create_order/create_order_resquest.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_bloc.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_response.dart';
import 'package:treak_and_trail/Screen/payment/paymentList_Api/paymentGatewayList_state.dart';
import 'package:treak_and_trail/Utils/GlobalTextField.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/main.dart';
import '../../API/Checkout/entity/get_payment_method_response.dart';
import '../../API/Product/entity/product_list_response.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/route_constraint.dart';
import '../../Constraints/shared_prefrence_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/ButtonUI.dart';
import '../../Utils/custom_loader.dart';
import '../../Utils/helper.dart';
import '../../data/local/database_manager.dart';

class PaymentTab extends StatefulWidget {
  final TabController? tabController;
  final CreateOrderRequest createOrderRequest;


  const PaymentTab({Key? key, this.tabController,required this.createOrderRequest}) : super(key: key);

  @override
  State<PaymentTab> createState() => _PaymentTabState();
}

class _PaymentTabState extends State<PaymentTab> {
  int _selectedPaymentIndex = -1;

  TextEditingController coupan = TextEditingController();
  // PaymentMethodListBloc paymentMethodListBloc = PaymentMethodListBloc();
  GetPaymentMethodBloc getPaymentMethodBloc = GetPaymentMethodBloc();
  // List<PaymentMethodListResponse> paymentMethodList = [];
  List<PaymentMethodNew> paymentMethodList = [];

  CreateOrderBloc createOrderBloc = CreateOrderBloc();

  List<ProductDetail> cartList = [];
  double totalPrice = 0.0;
  String? urlcode;
  urlListener(){
    createOrderBloc.createOrderState.listen((value) {
      if(value.isCompleted()){
        urlcode=value.data!.urlCode;
        Navigator.push(context, MaterialPageRoute(builder: (context)=>WebviewScreen(url:"${RestConstants.appURL}/checkout?code=$urlcode&mobile=true"
        )));
        print("urlCode....$urlcode");
      }
      if(value.isError()){
        print("Error.......${value.error}");
        StringConstraint.somethingWentWrong.showToast(context);

      }
    });
  }

  
  @override
  void initState() {
    getAll();
    getCartListData();
    urlListener();

    // TODO: implement initState
    super.initState();
  }

  getAll() {
    getPaymentMethodBloc.paymentDs();
    paymentMethodListViewListener();
  }

  /// Product List Listener
  paymentMethodListViewListener() {
    print("111111111");
    getPaymentMethodBloc.paymentState.listen((value) async {
      print("Data...............$paymentMethodList");
      if (value.isCompleted()) {
        paymentMethodList = value.data!;
        if (value.isError()) {
          showToastMessage(
              text: StringConstraint.somethingWentWrong, context: context);
          print("Error..........${value.error}");
        }
      }
    });
  }

  getCartListData() async {
    cartList = await DatabaseManager.getProductCartList();
    updateTotalPrice();
    setState(() {
      cartList;
    });
  }

  updateTotalPrice() async {
    totalPrice = await Helper.getTotalProductPriceByNumberOfQuantity();
    setState(() {
      totalPrice;
    });
  }
  /// Stream Builder
  Widget _OrderListWidget(Size size) => StreamBuilder<GetPaymentMethodState>(
        stream: getPaymentMethodBloc.paymentState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Center(child: CustomLoaderOld(size: size.width * 0.2));
          }
          if (snapshot.data?.isCompleted() ?? false) {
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
            Text(
              StringConstraint.paymentMethod,
              style: FontStyleConstraint.montserratRegular14(
                AppColors.textSpanMain,
                fontWeight: FontWeight.w600,
              ),
            ),
            WidgetSpace.verticalSpace(5),
            Text(
              StringConstraint.chooseYourPaymentMethod,
              style: FontStyleConstraint.montserratRegular10(
                AppColors.textSpanMain,
                fontWeight: FontWeight.w400,
              ),
            ),
            WidgetSpace.verticalSpace(20),

            ///list of radio button
            _OrderListWidget(size),
            WidgetSpace.verticalSpace(2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: size.width * 0.65,
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///coupan textfield
                          GlobalTextField(
                            onTap: () {
                              Navigator.pushNamed(
                                  context, RouteNameConstraint.couponScreen);
                            },
                            controller: coupan,
                            textInputType: TextInputType.text,
                            prefixIcon: const Icon(Icons.search,
                                color: AppColors.slideActiveColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                WidgetSpace.verticalSpace(10),
                SizedBox(
                  width: size.width * 0.25,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ///coupan apply button
                          ButtonUI(
                            width: 90,
                            borderRadius: BorderRadius.circular(8),
                            textStyle: FontStyleConstraint.montserratRegular12(
                              AppColors.slideActiveColor,
                              fontWeight: FontWeight.w600,
                            ),
                            buttonColor: AppColors.whiteColor,
                            padding: const EdgeInsets.symmetric(vertical: 7),
                            borderColor: AppColors.borderColor,
                            buttonName: StringConstraint.apply,
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            WidgetSpace.verticalSpace(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ///subtotal text
                Text(
                  StringConstraint.subtotal,
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.addMinusColor,
                      fontWeight: FontWeight.w500),
                ),

                ///subtotal price
                Text(
                  "\$$totalPrice",
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.addMinusColor,
                      fontWeight: FontWeight.w500),
                )
              ],
            ),
            WidgetSpace.verticalSpace(10),

            ///shipping method text
            widget.createOrderRequest.shippingLines != null && widget.createOrderRequest.shippingLines!.isNotEmpty ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${widget.createOrderRequest.shippingLines![0].methodTitle ?? ""}",
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w500),
                ),

                ///price of shipping method
                Text(
                  "\$${widget.createOrderRequest.shippingLines![0].total ?? 0.0}",
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w400),
                )
              ],
            ) : Container(),
            WidgetSpace.verticalSpace(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ///total text
                Text(
                  StringConstraint.total,
                  style: FontStyleConstraint.montserratRegular12(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w500),
                ),

                ///total price
                Text(
                  "\$$totalPrice",
                  style: FontStyleConstraint.montserratRegular15(
                      AppColors.blackColor,
                      fontWeight: FontWeight.w500),
                )
              ],
            )
          ],
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 39,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ///back to shipping tab button
            Flexible(
              child: ButtonUI(
                onTap: () {
                  if (widget.tabController != null) {
                    widget.tabController!.animateTo(1);
                  }
                },
                width: size.width * 0.37,
                buttonName: StringConstraint.goBackToShipping,
                borderRadius: BorderRadius.circular(8),
                borderColor: AppColors.borderColor,
                padding: EdgeInsets.zero,
                textStyle: FontStyleConstraint.montserratRegular12(
                  AppColors.slideActiveColor,
                  fontWeight: FontWeight.w600,
                ),
                buttonColor: AppColors.whiteColor,
              ),
            ),

            ///payment button
            ButtonUI(
              onTap: (){

                print(SharedPref.localStorage.getString(SharedPrefConstraint.cookie));
                print(getCookie());
                if(_selectedPaymentIndex >= 0) {
                  widget.createOrderRequest.setPaid = true;
                  widget.createOrderRequest.paymentMethod =
                      paymentMethodList[_selectedPaymentIndex].id;
                  widget.createOrderRequest.paymentMethodTitle =
                      paymentMethodList[_selectedPaymentIndex].methodTitle;
                  widget.createOrderRequest.lineItems = [];
                  widget.createOrderRequest.customerId = getId();
                  widget.createOrderRequest.token = getCookie();

                  for (int i = 0; i < cartList.length; i++) {
                    widget.createOrderRequest.lineItems!.add(LineItems(
                        productId: cartList[i].id,
                        quantity: cartList[i].productQuantity
                    ));
                  }
                  print(widget.createOrderRequest.toJson());
                  createOrderBloc.craeteOrderDs(
                      createOrderRequest: widget.createOrderRequest);
                }
                else{
                  showToastMessage(context: context, text: StringConstraint.pleaseSelectPaymentMethod);
                }
              },
              width: size.width * 0.58,
              buttonName: StringConstraint.placeMyOrder,
              borderRadius: BorderRadius.circular(8),
              textStyle: FontStyleConstraint.montserratRegular12(
                AppColors.whiteColor,
                fontWeight: FontWeight.w600,
              ),
              buttonColor: AppColors.blackColor,
            )
          ],
        ),
      ),
    );
  }

  Padding mainWidget() {
    return Padding(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListView.builder(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            itemCount: paymentMethodList.length,
            itemBuilder: (context, index) {
              print("payment name ${paymentMethodList[index].title}");
              return RadioListTile(
                contentPadding: EdgeInsets.zero,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///payment name
                    Text(
                      paymentMethodList[index].title.toString(),
                      style: FontStyleConstraint.montserratRegular13(
                        AppColors.textSpanMain,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    WidgetSpace.verticalSpace(5),

                    ///description of payment text
                    if (_selectedPaymentIndex == index)
                      Text(
                        paymentMethodList[index].description.toString(),
                        style: FontStyleConstraint.montserratRegular10(
                            AppColors.c848484,
                            fontWeight: FontWeight.w400),
                      ),
                  ],
                ),
                value: index,
                groupValue: _selectedPaymentIndex,
                onChanged: (value) {
                  setState(() {
                    _selectedPaymentIndex = value as int;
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
