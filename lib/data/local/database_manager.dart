import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:treak_and_trail/API/Product/entity/product_list_response.dart';
import 'package:treak_and_trail/model/product/product_model.dart';


import '../../API/Product/entity/product_list_response.dart';
import '../../Database/model/address_view_model.dart';

class DatabaseManager {
  static const _databaseName = "999automotive.db";
  static const _databaseVersion = 1;
  static const columAutoId = 'id';

  /// Benefits Table And Colum.
  static const tblCart = 'tbl_cart';
  static const columCartProductId = 'product_id';
  static const columCartProductTotalQuantity = 'product_total_quantity';
  static const columCartProductName = 'product_name';
  static const columCartProductImage = 'product_image';
  static const columCartProductPrice = 'product_price';
  static const columCartProductQuantity = 'product_quantity';
  static const columCartProductDescription = 'product_description';

  static const tblAddress = 'tbl_address';
  static const columFirstName = 'first_name';
  static const columAddressId = 'address_id';
  static const columLastName = 'last_name';
  static const columMobileNumber = 'mobile_number';
  static const columEmailAddress = 'email_address';
  static const columCity = 'city';
  static const columApartment = 'apartment';
  static const columBlock = 'block';
  static const columStreetName = 'street_name';
  static const columZipcode = 'zip_code';
  static const columStateCode = 'state_code';
  static const columStateName = 'state_name';

  DatabaseManager._privateConstructor();

  static final DatabaseManager instance = DatabaseManager._privateConstructor();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    // lazily instantiate the db the first time it is accessed
    _database = await _initDatabase();
    if (_database != null) {
      _onConfigure(_database!);
    }
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: (db, oldVersion, newVersion) async {},
    );
  }

  // $columAutoId INTEGER PRIMARY KEY AUTOINCREMENT,
  static Future _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future _onCreate(Database db, int version) async {
    /// Cart Tables
    await db.execute('''
          CREATE TABLE $tblCart (
            
            $columCartProductId INTEGER PRIMARY KEY,
            $columCartProductQuantity INTEGER KEY,
              $columCartProductTotalQuantity INTEGER KEY,
            $columCartProductImage TEXT,
            $columCartProductName TEXT,
            $columCartProductDescription TEXT,
            $columCartProductPrice REAL
            )
          ''');

    await db.execute('''
          CREATE TABLE $tblAddress (
             
            $columAddressId INTEGER PRIMARY KEY AUTOINCREMENT,
            $columFirstName TEXT,
            $columLastName TEXT,
            $columMobileNumber TEXT,
            $columEmailAddress TEXT,
            $columCity TEXT,
            $columApartment TEXT,
            $columBlock TEXT,
            $columStreetName TEXT,
            $columZipcode TEXT
            )
          ''');
  }

  /// insert address to local db.
  static Future<int> addToAddress(AddressViewModel addressViewModel) async {
    Database db = await instance.database;
    Map<String, dynamic> data = {
      DatabaseManager.columAddressId: addressViewModel.id,
      DatabaseManager.columFirstName: addressViewModel.firstName,
      DatabaseManager.columLastName: addressViewModel.lastName,
      DatabaseManager.columMobileNumber: addressViewModel.mobileNumber,
      DatabaseManager.columEmailAddress: addressViewModel.emailAddress,
      DatabaseManager.columCity: addressViewModel.city,
      DatabaseManager.columApartment: addressViewModel.apartment,
      DatabaseManager.columBlock: addressViewModel.block,
      DatabaseManager.columStreetName: addressViewModel.streetName,
      DatabaseManager.columZipcode: addressViewModel.zipcode,
      // DatabaseManager.columCartProductTotalQuantity :totalQuantity,
    };
    int result = await db.insert(tblAddress, data,
        conflictAlgorithm: ConflictAlgorithm.abort);
    return result;
  }

  // ------------------ Benefits Data ----------------------- \\
  /// insert  product to local db.
  static Future<int> addToCartProduct(ProductDetail productModel) async {
    Database db = await instance.database;

    Map<String, dynamic> data = {
      DatabaseManager.columCartProductId: productModel.id,
      DatabaseManager.columCartProductName: productModel.name,
      DatabaseManager.columCartProductPrice: productModel.price,
      DatabaseManager.columCartProductQuantity: 1,
      DatabaseManager.columCartProductDescription: productModel.description,
      DatabaseManager.columCartProductImage:(((productModel.images?.length)??0)>0)? (productModel.images?[0].src):"${productModel.productImage}",
      // DatabaseManager.columCartProductTotalQuantity :totalQuantity,
    };
    int result = await db.insert(tblCart, data,
        conflictAlgorithm: ConflictAlgorithm.abort);
    return result;
  }

  static Future<int> removeAddress(int addressId) async {
    Database db = await instance.database;
    int result = await db.delete(
      tblAddress,
      where: '$columAddressId = ?',
      whereArgs: [addressId],
    );
    return result;
  }

  static Future<int> removeProductFromCart(int productId) async {
    Database db = await instance.database;
    int result = await db.delete(
      tblCart,
      where: '$columCartProductId = ?',
      whereArgs: [productId],
    );
    return result;
  }

  static Future<void> clearTables() async {
    Database db = await instance.database;
    await db.transaction((txn) async {
      await db.execute('DROP TABLE IF EXISTS $tblCart');
    });
  }

  static Future<int> updateProductQuantity(
      int productId, int productQuantity) async {
    Database db = await instance.database;
    return await db.rawUpdate('''
    UPDATE $tblCart
    SET $columCartProductQuantity = $productQuantity
    WHERE $columCartProductId = ?
  ''', [productId]);
  }

  static Future<int> updateAddress(
      int addressId,
      String firstName,
      String lastName,
      String mobileNumber,
      String emailAddress,
      String city,
      String apartment,
      String block,
      String streetName,
      String zipcode) async {
    Database db = await instance.database;
    return await db.rawUpdate('''
    UPDATE $tblAddress
    SET $columFirstName = ?,
        $columLastName = ?,
        $columMobileNumber = ?,
        $columEmailAddress = ?,
        $columCity = ?,
        $columApartment = ?,
        $columBlock = ?,
        $columStreetName = ?,
        $columZipcode = ?
    WHERE $columAddressId = ?''',
        [
          firstName,
          lastName,
          mobileNumber,
          emailAddress,
          city,
          apartment,
          block,
          streetName,
          zipcode,
          addressId
        ]);
  }


  // static Future<int> updateAddress(
  //     int addressId,
  //     String firstName,
  //     String lastName,
  //     String mobileNumber,
  //     String emailAddress,
  //     String city,
  //     String apartment,
  //     String block,
  //     String streetName,
  //     String zipcode,
  //
  //     ) async {Database db = await instance.database;
  //   return await db.rawUpdate('''
  //   UPDATE $tblAddress
  //   SET $columFirstName = $firstName
  //   SET $columLastName = $lastName
  //   SET $columMobileNumber = $mobileNumber
  //   SET $columEmailAddress = $emailAddress
  //   SET $columCity = $city
  //   SET $columApartment = $apartment
  //   SET $columBlock = $block
  //   SET $columStreetName = $streetName
  //   SET $columZipcode = $zipcode
  //     WHERE $columAddressId = ? ''',
  //       [addressId]
  //   );
  // }

  static Future<ProductDetail?> getProductById(int id) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> result = await db
        .query(tblCart, where: '$columCartProductId = ?', whereArgs: [id]);

    return result.isNotEmpty ? ProductDetail.fromDBMap(result.first) : null;
  }

  static Future<bool> getAddressById(int id) async {
    Database db = await instance.database;
    List<Map<String, dynamic>> result = await db
        .query(tblAddress, where: '$columAddressId = ?', whereArgs: [id]);
    return result.isNotEmpty ? true : false;
  }

  /// This method is used for the get product list from the local database.
  static Future<List<ProductDetail>> getProductCartList() async {
    Database db = await instance.database;
    List<Map<String, dynamic>> rows =
    await db.query(tblCart, orderBy: '$columCartProductName ASC');
    List<ProductDetail> list = [];
    for (var row in rows) {
      list.add(ProductDetail.fromDBMap(row));
    }
    return list;
  }

  static Future<List<AddressViewModel>> getSaveAddressList() async {
    Database db = await instance.database;
    List<Map<String, dynamic>> rows = await db.query(tblAddress);
    List<AddressViewModel> list = [];
    for (var row in rows) {
      list.add(AddressViewModel.fromDBMap(row));
    }
    return list;
  }
}
