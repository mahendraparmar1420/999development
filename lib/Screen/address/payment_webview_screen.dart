// import 'dart:js_util';
//
// import 'package:flutter/material.dart';
// import 'package:treak_and_trail/Screen/address/webviewCheckout.dart';
//
// class WebviewCheckout extends StatefulWidget {
//   final String? url;
//   final Function? onFinish;
//   final Function? onClose;
//   final String? token;
//
//
//   const WebviewCheckout({super.key,this.url,this.token,this.onClose,this.onFinish});
//
//   @override
//   State<WebviewCheckout> createState() => _WebviewCheckoutState();
// }
//
// class _WebviewCheckoutState extends State<WebviewCheckout>   {
//   int selectedIndex=1;
//   String? orderId;
//
//
//   void handleUrlChanged(String url) {
//     if (url.contains('/order-received/')) {
//       final items = url.split('/order-received/');
//       if (items.length > 1) {
//         orderId = items[1].split('/')[0];
//       }
//     }
//     if(url.contains('checkout/success')){
//       orderId='0';
//     }
//     if(url.contains('thank-you')){
//       orderId='0';
//     }
//
//     if(url.contains('/order-confirmation')){
//       var uri=Uri.parse(url);
//       orderId=(uri.queryParameters['id_order']??0).toString();
//     }
//
//     if(url.contains('/checkout/order-confirmation')){
//       orderId='0';
//     }
//     if(orderId!=null){
//       widget.onFinish?.call(orderId);
//       Navigator.of(context).pop();
//     }
//
//     if(url.contains('/member-login/')){
//       orderId='0';
//       widget.onFinish?.call(orderId);
//       Navigator.of(context).pop();
//     }
//
//     if(url.contains('common/home')){
//       Navigator.of(context).pop();
//     }
//
//   }
//   @override
//   Widget build(BuildContext context) {
//     Map<dynamic,dynamic> checkoutMap={
//       'url':'',
//       'headers':<String,String>{}
//     };
//
//     if(widget.url  != null){
//       checkoutMap['url']=widget.url;
//
//     }
//     return Webview(
//         url: checkoutMap['url']??'',
//         onClosed:() {
//           widget.onFinish?.call(orderId);
//           widget.onClose?.call();
//       },
//       onPageFinished: handleUrlChanged,
//     );
//   }
// }