import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/image_constraint.dart';
import 'package:treak_and_trail/API/Coupan/entity/couponsList_response.dart';
import 'package:treak_and_trail/API/Coupan/state/couponsList_state.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';

import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Constraints/string_constraint.dart';
import '../../Utils/custom_loader.dart';
import '../../API/Coupan/bloc/couponsList_bloc.dart';

class CouponScreen extends StatefulWidget {
  const CouponScreen({super.key});

  @override
  State<CouponScreen> createState() => _CouponScreenState();
}

class _CouponScreenState extends State<CouponScreen> {
  TextEditingController searchController = TextEditingController();
  CouponsListBloc couponsListBloc = CouponsListBloc();
  List<CouponsListResponse> couponsList = [];

  getAll() {
    couponsListBloc.CouponsListDS();
    couponsListViewListener();
  }

  @override
  void initState() {
    // TODO: implement initState
    // print("nameeeeeeeeeeeeeeeeeee------>${productList[0].name.toString()}");
    getAll();
    super.initState();
  }

  /// Product List Listener
  couponsListViewListener() {
    couponsListBloc.couponsListState.listen((value) async {
      if (value.isCompleted()) {
        setState(() {
          couponsList = value.data ?? [];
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
  Widget _CouponsListWidget(Size size, List<CouponsListResponse> productList) =>
      StreamBuilder<CouponsListState>(
        stream: couponsListBloc.couponsListState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Padding(
              padding: const EdgeInsets.only(top: 250),
              child: CustomLoaderOld(size: size.width * 0.2),
            );
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return couponsListWidget();
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return Text('Error occurred!');
          }
          return Text('Loading...');
        },
      );

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.slideActiveColor),
        backgroundColor: Colors.white,
        title: Container(
          child: TextFormField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search...',
              border: InputBorder.none,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.clear, color: AppColors.slideActiveColor),
            onPressed: () {
              searchController.clear();
              setState(() {});
            },
          ),
        ],
      ),
      body: SafeArea(
          child: Column(
        children: [
          _CouponsListWidget(size, couponsList),
        ],
      )),
    );
  }

  couponsListWidget() {
    return ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: 2,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(18.0),
            child: Card(
              elevation: 7,
              child: Row(
                children: [
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "15.0% Discount",
                            // ListConstraint.couponTitle[index],
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: FontStyleConstraint.montserratRegular14(
                                AppColors.blackColor),
                          ),
                          WidgetSpace.verticalSpace(5),
                          Text(
                            "15% off Selected items",
                            // ListConstraint.couponSubTitle[index],
                            overflow: TextOverflow.ellipsis,
                            style: FontStyleConstraint.montserratRegular12(
                                AppColors.blackColor),
                          ),
                          WidgetSpace.verticalSpace(10),

                          ///use Now Button
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Valid till 30-11-2023",
                                style: FontStyleConstraint.montserratRegular12(
                                    Colors.red),
                                overflow: TextOverflow.ellipsis,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  "Use Now",
                                  style: FontStyleConstraint.poppinsMedium14(
                                      AppColors.slideActiveColor),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
