import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:treak_and_trail/Screen/NotifyListener/controller.dart';

import 'Constraints/route_constraint.dart';
import 'package:firebase_core/firebase_core.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey(debugLabel: "Main Navigator");

class SharedPref {
  static late SharedPreferences localStorage;
 // static late PackageInfo packageInfo;

  static Future init() async {
    localStorage = await SharedPreferences.getInstance();
    //packageInfo = (await PackageInfo.fromPlatform())!;
    // check();
  }
}
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SharedPref.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeTabController()),
        ChangeNotifierProvider(create: (context) => GetCategoryId()),
        ChangeNotifierProvider(create: (context)=> WishListProduct())
      ],
      child: const MyApp(),
    ),
  );
  // runApp(MultiProvider(providers: [], child: const MyApp()),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: '999 Automotive',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // initialRoute: RouteNameConstraint.signInScreen,
      // initialRoute: RouteNameConstraint.signUpScreen,
      initialRoute: RouteNameConstraint.bottomNavigationBar,
      routes: Routes.routes,
    );
  }
}
