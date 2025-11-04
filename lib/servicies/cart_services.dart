import 'dart:io';

import 'package:risha/core/utility/sqldb.dart';
import 'package:risha/model/local/cart/cart_item_model.dart';

import '../model/logo_design/logo_item.dart';

class CartServices {
  SqlDb sqlDb;
  CartServices(this.sqlDb);

  Future<int> addToCart({
    required int productID,
    required int count,
    required int price,
    required List<File> designImages,
    required List<LogoItemModel> iconImages,
  }) async {
    final String designImgsStr =
        designImages.map((file) => file.path).join(',');
    final iconImagesIterable = iconImages.map((file) => file);
    // تحقق إذا كان المنتج موجود بنفس الـ productID والتصاميم
    String checkSql = '''
    SELECT id, count, price FROM cart
    WHERE productID = $productID
   
  ''';
//  AND designImages = "$designImgsStr"
    List<Map> existingItems = await sqlDb.readData(checkSql);
    if (existingItems.isNotEmpty) {
      // المنتج موجود => نحدث العدد والسعر
      int existingId = existingItems.first['id'];
      int newCount = existingItems.first['count'] + count;
      int newPrice = existingItems.first['price'] + price;

      String updateSql = '''
      UPDATE cart
      SET count = $newCount, price = $newPrice
      WHERE id = $existingId
    ''';

      await sqlDb.updateData(updateSql);

      await addLogoes(existingId, iconImagesIterable);

      return existingId;
    } else {
      // المنتج غير موجود => نضيفه جديد
      String insertSql = '''
      INSERT INTO cart (productID, count, designImages, price)
      VALUES ($productID, $count, "$designImgsStr", $price)
    ''';

      int doneID = await sqlDb.insertData(insertSql);
      await addLogoes(doneID, iconImagesIterable);
      return doneID;
    }
    // String sql = '''
    //   INSERT INTO cart (productID, count, designImages , price)
    //   VALUES ($productID, $count, "$designImgsStr", $price)
    // ''';

    // int doneID = await sqlDb.insertData(sql);

    // await addLogoes(doneID, iconImagesIterable);

    // return doneID;
  }

  Future<void> addLogoes(
      int doneID, Iterable<LogoItemModel> iconImgsStr) async {
    List l = [];
    for (LogoItemModel element in iconImgsStr) {
      String sql2 = '''
      INSERT INTO cartLogo (cartID, size, type , path )
      VALUES ("$doneID", ${element.size!.id}, "${element.type!.id}" , "${element.file.path}" )
    ''';

      l.add(sql2);
    }
    // for (var query in l) {
    //   print(query);
    //   await sqlDb.insertData(query);
    // }

    await Future.wait(l.map((query) => sqlDb.insertData(query)));

    // await Future.wait([for (var i in l) sqlDb.insertData(i)]);
  }

  Future<List<Map<String, dynamic>>> getAllCartItems() async {
    String sql = 'SELECT * FROM cart';
    return await sqlDb.readData(sql);
  }

  Future<List<LogoItemModel>> getAllItemLogos(int cartID) async {
    List<LogoItemModel> lis = [];
    String sql = 'SELECT * FROM cartLogo WHERE cartID = "$cartID"';
    final sqlList = await sqlDb.readData(sql);

    for (var element in sqlList) {
      // print(element);
      lis.add(LogoItemModel.fromJson(element));
    }

    return lis;
  }

  Future<CartItemModel?> getCartItemForProduct(int productID) async {
    String sql = 'SELECT * FROM cart WHERE productID = "$productID"';
    final res = await sqlDb.readData(sql);
    if (res.isNotEmpty) {
      return CartItemModel.fromMap(res.first);
    } else {
      return null;
    }
  }

  Future<int> removeCartItem(
      // String productID,
      int cartID) async {
    String sql = 'DELETE FROM cart WHERE id = "$cartID"';
    String sql2 = 'DELETE FROM cartLogo WHERE cartID = "$cartID"';

    final resulte = await Future.wait([
      sqlDb.deleteData(sql),
      sqlDb.deleteData(sql2)
    ] as Iterable<Future<int>>);

    return resulte[0];
  }

  Future<bool> clearCart() async {
    String sql = 'DELETE FROM cart';
    String sql2 = 'DELETE FROM cartLogo';
    try {
      await Future.wait(
          [sqlDb.deleteData(sql), sqlDb.deleteData(sql2)] as Iterable<Future>);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<int> updateItemCount(CartItemModel item) async {
    String sql =
        'UPDATE cart SET count = ${item.count} , price =${item.price} WHERE id = ${item.id}';
    return await sqlDb.updateData(sql);
  }
}
