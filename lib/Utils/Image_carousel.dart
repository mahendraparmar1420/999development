//
//
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:treak_and_trail/Constraints/image_constraint.dart';
//
// import '../Constraints/list_constraint.dart';
// import 'indicator_dot.dart';
//
//
// class ImageCarousel extends StatefulWidget {
//   const ImageCarousel({Key? key}) : super(key: key);
//
//   @override
//   State<ImageCarousel> createState() => _ImageCarouselState();
// }
//
// class _ImageCarouselState extends State<ImageCarousel> {
//   // List<BannerList> bannerListData = [];
//   // BannerListBloc bannerListBloc = BannerListBloc();
//
//   // bannerListDataListen() {
//   //   print("GGGGGGGGGGGG");
//   //   bannerListBloc.bannerListState.listen((value) async {
//   //     print("B1");
//   //     if (value.isCompleted()) {
//   //       print("B2");
//   //       if (value.data!.data!.isNotEmpty) {
//   //         print("B3");
//   //         for (int i = 0; i < value.data!.data!.length; i++) {
//   //           bannerListData.add(value.data!.data![i]);
//   //         }
//   //       }
//   //       if (mounted) {
//   //         setState(() {});
//   //       }
//   //     } else {}
//   //
//   //     if (value.isError()) {
//   //       print("B4");
//   //       StringConstraint.somethingWrong.showToast(context);
//   //     }
//   //   });
//   // }
//
//
//   /// Banner View Listener
//   // bannerView() {
//   //   bannerListBloc.bannerListState.listen((value) async {
//   //     if (value.isCompleted()) {
//   //       if (value.data!.data!.isNotEmpty) {
//   //         bannerListData = value.data!.data!;
//   //         setState(() {});
//   //
//   //       }
//   //       if (value.isError()) {
//   //         StringConstraint.somethingWrong.showToast(context);
//   //       }
//   //     }});
//   // }
//
//   @override
//   // void initState() {
//   //   getAll();
//   //   // TODO: implement initState
//   //   super.initState();
//   // }
//
//   // getAll(){
//   //   bannerListBloc.bannerListView();
//   //   bannerView();
//   // }
//
//   int _currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return Column(
//       children: [
//         AspectRatio(
//           aspectRatio: 1.81,
//           child: Stack(
//             alignment: Alignment.bottomRight,
//             children: [
//               PageView.builder(
//                 itemCount: ListConstraint.bannerImage.length,
//                 onPageChanged: (value) {
//                   setState(() {
//                     _currentIndex = value;
//                   });
//                 },
//                 itemBuilder: (context, index) => ClipRRect(
//                   borderRadius: BorderRadius.circular(size.height * 0.002),
//                   child: Image.asset(ImageConstraint.banner1,
//                       fit: BoxFit.fill),
//                 ),
//               ),
//
//             ],
//           ),
//         ),
//         SizedBox(
//           height: size.height * 0.015,
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(
//             ListConstraint.bannerImage.length,
//                 (index) => Padding(
//               padding: EdgeInsets.only(
//                 left: size.width * 0.01,
//               ),
//               child: IndicatorDot(isActive: index == _currentIndex),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// //
// // /File name : image_carousel.dart
// // /Developer: Jigar Bhakhar
// // /Date: 3rd May 2023
// // /Purpose : Image Scroll view
// //
// // import 'package:flutter/material.dart';
// //
// // import '../Constraint/list_constraint.dart';
// // import '../Utils/indicator_dot.dart';
// //
// // class ImageCarousel extends StatefulWidget {
// //   const ImageCarousel({Key? key}) : super(key: key);
// //
// //   @override
// //   State<ImageCarousel> createState() => _ImageCarouselState();
// // }
// //
// // class _ImageCarouselState extends State<ImageCarousel> {
// //   int _currentIndex = 0;
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     Size size = MediaQuery.of(context).size;
// //     return AspectRatio(
// //       aspectRatio: 1.81,
// //       child: Stack(
// //         alignment: Alignment.bottomRight,
// //         children: [
// //           PageView.builder(
// //             itemCount: ListConstraint.coverImage.length,
// //             onPageChanged: (value) {
// //               setState(() {
// //                 _currentIndex = value;
// //               });
// //             },
// //             itemBuilder: (context, index) => ClipRRect(
// //               borderRadius: BorderRadius.circular(size.height * 0.002),
// //               child: Image.asset(ListConstraint.coverImage[index],
// //                   fit: BoxFit.fill),
// //             ),
// //           ),
// //           Positioned(
// //             bottom: size.height * 0.01,
// //             right: size.width * 0.04,
// //             child: Row(
// //               children: List.generate(
// //                 ListConstraint.coverImage.length,
// //                     (index) => Padding(
// //                   padding: EdgeInsets.only(
// //                     left: size.width * 0.01,
// //                   ),
// //                   child: IndicatorDot(isActive: index == _currentIndex),
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

import 'package:flutter/material.dart';
import 'package:treak_and_trail/Utils/image_helper.dart';
import 'indicator_dot.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> imageList;
  final BoxFit fit;
  final double height; // Added height property

  const ImageCarousel(
      {Key? key,
      required this.imageList,
      required this.fit,
      required this.height})
      : super(key: key);

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1.81,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              PageView.builder(
                itemCount: widget.imageList.length,
                onPageChanged: (value) {
                  setState(() {
                    _currentIndex = value;
                  });
                },
                itemBuilder: (context, index) => ClipRRect(
                  borderRadius: BorderRadius.circular(size.height * 0.002),
                  child: ViewImage(url:
                    widget.imageList[index],

                    // fit: widget.fit,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: widget.height,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.imageList.length,
            (index) => Padding(
              padding: EdgeInsets.only(left: size.width * 0.01),
              child: IndicatorDot(isActive: index == _currentIndex),
            ),
          ),
        ),
      ],
    );
  }
}
