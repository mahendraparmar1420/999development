import '../API/Product/entity/product_list_response.dart';

/// File Name : String_constraint.dart
/// Created by: Jigar Bhakhar
/// Created Date : 09-Nov-2023
/// Purpose : for All String Collection

class StringConstraint {

  static const String appName = "999automotive";
  static const String somethingWrong = "Something Wrong";



  ///Welcome
  static const String welcomeTo = "Welcome to";
  static const String trekTrail = "Trek & Trail";
  static const String existingCustomer = "Existing  customer";
  static const String signIn = "Sign in";
  static const String newCustomer = "New customer? ";
  static const String createNewAccount = "Create new account";
  static const String skip = "Skip";

  ///Login Screen
  static const String signInToContinue = "Sign in to Continue";
  static const String loginMessage = "Unlock full functionality! Please log in or register to access all features and personalize your experience. Join us now!";
  static const String createAccount = "Create an account";
  static const String oR = "OR ";
  static const String loginToYourAcc = "Login to your account";
  static const String username = "Username";
  static const String password = "Password";
  static const String forgotPassword = "Forgot Password?";
  static const String doNotHaveAAccount = "don't have a account? ";
  static const String registerNow = "Register Now";
  static const String signInWithGoogle = "Sign in with Google";
  static const String signInWithFacebook = "Sign in with Facebook";
  static const String orContinueWith = "Or Continue With";
  static const String logIn = "Log In";
  static const String userLoginSuccess="User Login Successfully";

  ///Sing Up
  static const String email = "Email";
  static const String signUpToContinue = "Sign Up to Continue";
  static const String agreeTheTermsOfUseAndPrivacyPolicy =
      "Agree the terms of use and privacy policy";
  static const String signUp = "Sign up";
  static const String noAccount = "Don't have an account? ";

  ///Successfully login/register
  static const String drCustomer = "Dr customer";
  static const String continueText = "continue";

  ///Home Screen
  static const String categories = "Categories";
  static const String featureProduct = "Featured Products";
  static const String engine = "Engine";
  static const String transmission = "Transmission";
  static const String exhausts = "Exhausts";
  static const String interior = "Interior";
  static const String suspension = "Suspension";
  static const String description1 = "Invidia Q300 Valved Catback Exhaust w/Oval Ti Rolled Tips";
  static const String description2 = "3D print REGO plate holder for Audi Honeycomb front grill";
  static const String description3 = "KW COILOVER KIT V3 – VW MK6 R / MK5 GTI";
  static const String addToCart = "Add To Cart";
  static const String submit = "Submit";
  static const String buyNow = "Buy Now";
  static const String gstInc = " GST inc";

  ///Wishlist
  static const String wishList = "Wishlist";
  static const String yourProductWishList = "Your products wishlist";
  static const String addProduct = "Add Products";
  static const String clearAll = "Clear All";
  static const String emptyWishlit = "This wishlist is empty.";
  static const String emptyWishlit1 = "You don't have any products in the wishlist yet.You will find a lot of interesting products on our \"Shop\" page.";
  static const String returnToShop = "Return to shop";
  static const String removeWishlist="Product removed from wishlist";
  static const String addWishlist="Product added to wishlist";

  ///Categories
  static const String airIntake = "Air Intake System";
  static const String brakesRotors = "Brakes/Rotors";
  static const String engineAccessories = "Engine Accessories";
  static const String engineBlock = "Engine Block Internals";
  static const String exhaustSystems = "Exhaust Systems";
  static const String generals = "Generals";
  static const String suspensions = "Suspension";
  static const String transmissionHaldex = "Transmission/Haldex";
  static const String turboKits = "Turbo Kits";

  ///Profile

  static const String verified = "Verified";
  static const String editInfo = "Edit Information";
  static const String myOrders = "My Orders";
  static const String myInfo = "My Information";
  static const String shippingAddress = "Shipping Address";
  static const String setting = "Setting";
  static const String notification = "Notification";
  static const String logOut = "Log Out";
  static const String changePhoto = "Change Photo";
  static const String userInformation = "User Information";
  static const String save = "Save";

  ///Cart
  static const String cart = "Cart";
  static const String totalAmount = "Total Amount";
  static const String includeShipping = "(Total does not include shipping)";
  static const String checkOut = "Checkout";
  static const String addInCart="Product Added in Cart";

  ///MyOrder
  static const String deliver = "Delivered";
  static const String processing = "Processing";
  static const String cancelled = "Cancelled";
  static const String detail = "Details";
  static const String order = "Order";
  static const String trackingNumber = "Tracking Number : ";
  static const String quantity = "Quantity : ";
  static const String totalPrice = "Total Price : ";


  ///image select
  static const String chooseFrom = "Choose From";
  static const gallery = "Gallery";
  static const camera = "Camera";

  ///CheckOut
  static const String address = "Address";
  static const String shipping = "Shipping";
  static const String payment = "Payment";
  static const String saveAddress = "Save Address";
  static const String selectAddress = "Select Address";
  static const String shippingMethod = "Shipping Method";
  static const String paymentMethod = "Payment Methods";
  static const String chooseYourPaymentMethod = "Choose Your Payment Methods";
  static const String goBack = "Go Back";
  static const String goBackToShipping = "Go Back ToShipping";
  static const String continueToPayment = "Continue To Payment";
  static const String continueToShipping = "Continue To Shipping";
  static const String placeMyOrder = "PLACE MY ORDER";
  static const String country = "Country";
  static const String australia = "Australia";
  static const String addAddress = "Add Address";
  static const String apply = "Apply";
  static const String subtotal = "Subtotal";
  static const String total = "Total";

  ///Database Filed
  static const users = 'users';
  static const id = 'id';
  static const productName = 'productName';
  static const productQty = 'productQty';
  static const productUnit = 'productUnit';
  static const productPrice = "productPrice";
  static const productImage = "productImages";
  static const productId = "productId";
  static const productDiscount = "productDiscount";
  static const productPurchaseDate = "Order Date:";


  ///Coupan
  static const String fixedCart = "Fixed Cart";
  static const String fixedCartDiscount = "Fixed Cart DisCount";
  static const String discount = "DisCount";
  static const String expired = "Expired";
  static const String useNow = "Use Now";
  static const String amountOff = "Amount off products will code";
  static const String validTill = "Valid till";
  static const String couponApplyText = "";
  static const String currencySymbol = "\$";

  ///
  static const String delivered = "Delivered";
  static const String details = "Details";

  ///--------------- order enum ----------------------------------
  static const pending = "Pending";
  static const accept = "Accepted";
  static const completed = "Completed";

  /// Exception
  static String serverError =
      'Couldn\'t connect with server. Please try again.';
  static const String invalidOTP = "Invalid OTP";
  static const String enterValidOTP = "Enter Valid OTP";
  static const String noDataFound = "No Data Found";

  static String somethingWrong2 = 'Something went wrong, please try again!';
  static String somethingWrong3 =
      'Something went wrong, please Delete and try again!';

  static String errorStatusCodeText =
      "  static String errorStatusCodeText  = Error Occurred while Communication with Server with StatusCode";
  static String communicationError = "Error During Communication";
  static String invalidRequestText = "Invalid Request";
  static String unAuthorisedText = "Unauthorised";
  static String invalidInput = "Invalid Input";
  static String loginCancelled="Login Cancelled";

  /// Authentication
  static const loginSuccessfully = "Login successfully";
  static const registerSuccessfully = "User registered successfully";

  /// Order
  static const somethingWentWrong = "Something Went Wrong";
  static const pleaseLoginFirst = "Kindly log in or register first";
  static const pleaseAddToCart = "Your cart is empty!";
  static const pleaseSelectShippingMethod= "Please select a shipping method";
  static const pleaseSelectPaymentMethod= "Please select a payment method";

}

class ListConstraint {

  static const  List<String> countryList = [
    'Australian Capital Territory',
    'New South Wales',
    'Northern Territory',
    'Queensland',
    'south Australia',
    'Tasmania',
    'Victoria',
    'Western Australia',
  ];

}

class GlobalList {
  static List<ProductDetail> wishlist=[];
}

class ErrorStringConstraint {

  static const String userNameOrEmail = "Please enter your username or email address";
  static const String passwordRequire = "Password is required";
  static const String firstName = "Please enter your first name";
  static const String lastName = "Please enter your last name";
  static const String validEmail = "Please enter a valid email address";
  static const String entreEmail = "Please enter your email address";
  static const String entrePass = "Please enter your password";
  static const String validPass = "Password must contain both letters and numbers";
  static const String char6Pass = "Password must be at least 6 characters long";
  static const String mobileNum = 'Please enter your mobile number';
  static const String validMobileNum = 'Please enter a valid 10-digit mobile number';
  static const String selectState = "please select your state";
  static const String city = 'Please enter your city';
  static const String apartment = 'Please enter your apartment name';
  static const String block = 'Please enter the block information';
  static const String streetName = 'Please enter the street name';
  static const String entreZipcode = 'Please enter the ZIP code';
  static const String validZipcode = 'Please enter a valid 5-digit ZIP code';
  static const String agree = 'Please agree the terms and condition';
  static const String pleaseLoginFirst="Please Login First";


}

class HintStringConstraint {

  static const String entrePass = "Entre your password";
  static const String usernameOrEmail = "Username or email address";
  static const String firstName = "First Name";
  static const String displayName = "Display Name";
  static const String lastName = "Last Name";
  static const String email = "Email Address";
  static const String gender = "Gender";
  static const String mobileNumber = "Mobile Number";
  static const String city = "City";
  static const String apartment = "Apartment";
  static const String block = "Block";
  static const String streetName = "Street Name";
  static const String zipCode = "ZipCode";
  static const String stateName = "State";
  static const String countryName = "Country";




}



class MsgStringConstraint {
  static const String successMsg =
      "congratulations, your account\nhas been successfully created";
}
