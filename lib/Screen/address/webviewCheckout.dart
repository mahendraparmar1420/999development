import 'package:flutter/material.dart';
import 'package:treak_and_trail/Constraints/route_constraint.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewScreen extends StatefulWidget {
  final String url;
  final Function(String url)? onPageFinished;
  final Function? onClosed;

  const WebviewScreen({Key? key, required this.url,this.onClosed,this.onPageFinished}) : super(key: key);

  @override
  State<WebviewScreen> createState() => _WebviewScreenState();
}

class _WebviewScreenState extends State<WebviewScreen> {
  String? orderId;
  int selectedIndex = 1;

  void onFinishLoading() {
    setState(() {
      selectedIndex = 0;
    });
  }

  void handleUrlChanged(String url) {
    if (url.contains('/order-received/')) {
      final items = url.split('/order-received/');
      if (items.length > 1) {
        orderId = items[1].split('/')[0];
      }
    }

    if (url.contains('checkout/success')) {
      orderId = '0';
    }

    if (url.contains('thank-you')) {
      orderId = '0';
    }

    // shopify url final checkout
    if (url.contains('thank_you')) {
      orderId = '0';
    }

    /// BigCommerce.
    if (url.contains('/checkout/order-confirmation')) {
      orderId = '0';
    }

    /// Prestashop
    if (url.contains('/order-confirmation')) {
      var uri = Uri.parse(url);
      orderId = (uri.queryParameters['id_order'] ?? 0).toString();
    }


    /// Finally
    if (orderId != null) {
      // widget.onFinish?.call(orderId);
      // if (kPaymentConfig.showWebviewCheckoutSuccessScreen) {
        Navigator.of(context).pop();
      // }
    }


    // opencart: exit webview when user press `continue` button after showing 'checkout/success' page. For example https://opencart-demo.mstore.io/index.php?route=checkout/success
    if (url.contains('common/home')) {
      Navigator.of(context).pop();
    }
  }


  late Future<dynamic> _urlOpeningFuture;
  late final WebViewController controller;

  @override
  initState(){
    super.initState();
    // _urlOpeningFuture=openUrl(widget.url);
    controller=WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
          NavigationDelegate(
            onUrlChange: (UrlChange urlChange){
              print("URL Chnage ${urlChange.url}");
              print("Hello ==>>> ${urlChange.url!.contains('/product')}");
              if (urlChange.url!.contains('/product')){
                Navigator.pushNamedAndRemoveUntil(context, RouteNameConstraint.bottomNavigationBar, (route) => false);
              }
              if (urlChange.url!.contains('/order-received/')) {
                final items = urlChange.url!.split('/order-received/');
                if (items.length > 1) {
                  orderId = items[1].split('/')[0];
                }
              }

              if (urlChange.url!.contains('checkout/success')) {
                orderId = '0';
              }

              if (urlChange.url!.contains('thank-you')) {
                orderId = '0';
              }

              // shopify url final checkout
              if (urlChange.url!.contains('thank_you')) {
                orderId = '0';
              }
            },
            onProgress: (int progress){
              if(progress==100){
                onFinishLoading();
              }
            },
            onPageStarted: (String url){},
            onPageFinished: (String url)=>widget.onPageFinished?.call(url),
            onWebResourceError: (WebResourceError error){},
          )
      )
      ..loadRequest(Uri.parse(widget.url.toString()));
  }



  // @override
  // void initState() {
  //   super.initState();
  //   _urlOpeningFuture = openUrl(widget.url);
  //   controller = WebViewController()
  //     ..setJavaScriptMode(JavaScriptMode.unrestricted)
  //     ..setBackgroundColor(const Color(0x00000000))
  //     ..setNavigationDelegate(
  //       NavigationDelegate(
  //         onProgress: (int progress) {
  //           if (progress == 100) {
  //             onFinishLoading();
  //           }
  //         },
  //         onPageStarted: (String url) {},
  //         onPageFinished: (String url) => widget.onPageFinished?.call(url),
  //         onWebResourceError: (WebResourceError error) {},
  //         // onNavigationRequest: (NavigationRequest request) {},
  //       ),
  //     )
  //     ..loadRequest(Uri.parse(widget.url.toString()));
  // }

  Future<dynamic> openUrl(String url) async {
    try {
      if (await launchUrl(Uri.parse(url), mode: LaunchMode.inAppBrowserView)) {
        // Successfully launched the URL
      } else {
        print('#1: Could not launch $url');
      }
    } catch (e) {
      print('#2: Could not launch $url');
    }
  }

  @override
  void dispose() {
    controller.clearCache();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{
        return false;
      },child: Scaffold(
      appBar: AppBar(
      leading: IconButton(icon: Icon(Icons.arrow_back_ios_new_outlined,color: Colors.black,),onPressed: (){
        Navigator.pop(context);
        Navigator.pushNamedAndRemoveUntil(context, RouteNameConstraint.bottomNavigationBar, (route) => false);
      }),
      ),
        body: SafeArea(child: WebViewWidget(controller: controller))

        // FutureBuilder(
        //   future: _urlOpeningFuture,
        //   builder: (context, snapshot) {
        //     if (snapshot.connectionState == ConnectionState.done) {
        //       // You can return a widget based on the result of opening the URL
        //       return const Center(
        //         child: Text(""),
        //       );
        //     } else if (snapshot.hasError) {
        //       return const Center(
        //         child: Text('Error opening URL'),
        //       );
        //     } else {
        //       // You can return a loading indicator while the URL is being opened
        //       return const Center(
        //         child: CircularProgressIndicator(),
        //       );
        //     }
        //   },
        //
        // ),
      ),
    );
  }
}