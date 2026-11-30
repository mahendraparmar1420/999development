import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/font_style_constraint.dart';
import 'package:treak_and_trail/Screen/order/processing_Tab.dart';
import '../../Constraints/color_constraint.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/app_bar_widget.dart';
import 'cancel_Tab.dart';
import 'deliver_tab.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen>
    with TickerProviderStateMixin {
  ///tab bar controller
  TabController? _tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    ///initialization TabController
    _tabController = TabController(
      vsync: this,
      length: 3,
    );

    ///TabController Listener
    _tabController!.addListener(() {
      if (_tabController!.index == 0) {
        setState(() {});
      }
      if (_tabController!.index == 1) {
        setState(() {});
      }
      if (_tabController!.index == 2) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppBarWidget(
              appName: StringConstraint.myOrders,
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
                    ///My Order
                    Text(StringConstraint.myOrders,
                        style: FontStyleConstraint.montserratRegular14(
                            AppColors.textSpanMain,
                            fontWeight: FontWeight.w600)),
                    WidgetSpace.verticalSpace(10),

                    ///Tab Bar
                    SizedBox(
                      height: 40,
                      child: TabBar(
                        controller: _tabController!,
                        dividerColor: Colors.transparent,
                        indicatorColor: AppColors.slideActiveColor,
                        indicatorWeight: 0.5,
                        tabs: [
                          ///delivered
                          Text(StringConstraint.processing,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),

                          ///processing
                          Text("Cancelled",
                              // StringConstraint.deliver,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),

                          ///cancelled
                          Text("Failed",
                              // StringConstraint.cancelled,
                              style: FontStyleConstraint.montserratRegular12(
                                  AppColors.textSpanMain,
                                  fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ),

                    ///Tab bar view
                    Expanded(
                      child: TabBarView(
                        controller: _tabController!,
                        children: const [
                          ///delivered screen
                          ProcessingTab(),

                          ///processing screen
                          DeliverTab(),

                          ///cancelled screen
                          CancelTab(),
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
