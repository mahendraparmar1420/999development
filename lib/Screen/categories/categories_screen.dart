import 'package:flutter/material.dart';
import 'package:treak_and_trail/API/Category/bloc/category_bloc.dart';
import 'package:treak_and_trail/API/Category/state/category_state.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/image_constraint.dart';
import 'package:treak_and_trail/Constraints/string_constraint.dart';
import 'package:treak_and_trail/Utils/app_bar_widget.dart';
import 'package:treak_and_trail/Utils/app_utils.dart';
import 'package:treak_and_trail/Utils/category_card.dart';

import '../../API/Category/entity/category_response.dart';
import '../../Constraints/componet_constraint.dart';
import '../../Constraints/font_style_constraint.dart';
import '../../Utils/custom_loader.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {

  @override
  void initState() {
    // TODO: implement initState
    getAll();
    super.initState();
  }


  CategoryBloc productCategoriesBloc = CategoryBloc();
  List<Category> productCategories = [];

  getAll() {
    productCategoriesBloc.categoryDs();
    productCategoriesViewListener();
  }

  /// Product Categories Listener
  productCategoriesViewListener() {
    productCategoriesBloc.categoryState.listen((value) async {
      if (value.isCompleted()) {

        setState(() {
          productCategories = value.data!.categoryList!;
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
  Widget _ProductCategoriesWidget(Size size) =>
      StreamBuilder<CategoryState>(
        stream: productCategoriesBloc.categoryState,
        builder: (context, snapshot) {
          if (snapshot.data?.isLoading() ?? false) {
            return Padding(
              padding: const EdgeInsets.only(top: 250),
              child: CustomLoaderOld(size: size.width * 0.2),
            );
          }
          if (snapshot.data?.isCompleted() ?? false) {
            // Use the actual productList data to build the UI
            return productCategoriesWidget();
          }
          if (snapshot.data?.isError() ?? false) {
            // Handle error state if needed
            return Text('Error occurred!');
          }
          return Text('Loading...');
        },
      );


  List<String> categoriesList = [
    "Air Intake System",
    "Brakes/Rotors",
    "Engine Accessories",
    "Engine Block Internals",
    "Exhaust Systems",
    "Generals",
    "Suspension",
    "Transmission/Haldex",
    "Turbo Kits",
  ];

  List<String> imageList = [
    ImageConstraint.engine,
    ImageConstraint.engine,
    ImageConstraint.engine,
    ImageConstraint.engine,
    ImageConstraint.exhausts,
    ImageConstraint.engine,
    ImageConstraint.suspension,
    ImageConstraint.transmission,
    ImageConstraint.engine,
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.menu, size: 30),
                    Image.asset("assets/images/999logo_m_300x.png",
                        height: size.width * 0.07),
                    Padding(
                      padding: EdgeInsets.only(right: 3),
                      child: ImageIcon(
                        AssetImage("assets/images/search.png"),
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              WidgetSpace.verticalSpace(10),
              _ProductCategoriesWidget(size)
            ],
          )),
    );
  }

  Padding productCategoriesWidget() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ///Categories Text
          // Text(StringConstraint.categories,
          //     style: FontStyleConstraint.montserratRegular14(AppColors.blackColor,
          //         fontWeight: FontWeight.w600)),
          // WidgetSpace.verticalSpace(20),
          ///List of Categories
          Container(
            child: GridView.builder(
                itemCount: productCategories.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12.0,
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 1,
                ),
                itemBuilder: (BuildContext context, int subIndex) {
                  return CategoryCard(id: productCategories[subIndex].id.toString(), image: productCategories[subIndex].image.toString(), name: productCategories[subIndex].name!);
                }),
          )
        ],
      ),
    );
  }
}
