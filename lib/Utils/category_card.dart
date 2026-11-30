import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/Constraints/color_constraint.dart';
import 'package:treak_and_trail/Constraints/componet_constraint.dart';
import 'package:treak_and_trail/Screen/NotifyListener/controller.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';

import '../Constraints/font_style_constraint.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key,required this.id,required this.image,required this.name,this.color,this.borderRadius,this.textStyle});
  final Color? color;
  final String name;
  final String image;
  final String id;
  final BorderRadiusGeometry? borderRadius;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: (){
        Provider.of<GetCategoryId>(context,listen: false).changeCategoryId(id);
        Navigator.pop(context);
        Provider.of<HomeTabController>(context,listen: false).changeProductTab(Tabs.product, 1);
      },
      child: Card(
        elevation: 0,
        color: color??AppColors.cardColor,
        shape: RoundedRectangleBorder(borderRadius: borderRadius??BoxDecorationCustom.borderRadius4),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: 5.0, horizontal: 7),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ///image
              Expanded(
                flex: 5,
                child: ViewImage(
                  url: image,
                ),
              ),
              // WidgetSpace.verticalSpace(5),
              ///name
              Expanded(
                flex: 4,
                child: Text(
                  name,
                  // overflow: TextOverflow.ellipsis,
                  style:  textStyle ??
                      FontStyleConstraint.poppinsRegular12(AppColors.blackColor),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
