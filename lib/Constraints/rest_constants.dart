class RestConstants {

  static const String consumerKey =
      "ck_24e167da8646c2202aed8d017eb1f0d2b1db4781";
  static const String consumerSecret =
      "cs_270e1ce84426819985b16ff278ba22b26f067913";


  // static const String baseURL = "https://999automotive.com.au/wp-json/wc/v3";
  // static const String productList = "/products/search=bosch&consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913";
  static const String productList = "products/";
  static const String productCategories = "products/categories?consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913";
  static const String orderDetails = "orders/";
  // static const String productDetails = "/products/13461?consumer_key=ck_24e167da8646c2202aed8d017eb1f0d2b1db4781&consumer_secret=cs_270e1ce84426819985b16ff278ba22b26f067913";
  static const String productDetails = "products/";
  static const String updateProfile = "wp-json/api/flutter_user/update_user_profile";
  static const String myInformation = "customers/";
  static const String signUp = "signup?";



  /// Base URL
  static const String appURL = "https://999automotive.com.au";
  static const String wpJson = "/wp-json";
  static const String wc = "/wc";
  static const String version = "/v3";
  static const String baseURL = "$appURL$wpJson$wc$version/";
  static const String registerUser = "signup";
  static const String login = "login";
  static const String products = "products";
  static const String category = "products/categories";
  static const String brands = "brands";
  static const String removeWishlist="remove-wishlist-products";
  static const String wishlist="wishlist";
  static const String customers="customers";
  static const String shippingMethods="shipping_methods";
  static const String paymentGateways="payment_gateways";

/// States
  static const String state = "/wp-json/api/flutter_user/get_states?country_code=AU";




  /// Login
  static const String googleLogin = "login-google";


  ///Orders
  static const String getAllOrders="orders";

}