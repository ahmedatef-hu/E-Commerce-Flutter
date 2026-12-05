import 'package:dio/dio.dart';
import 'package:e_commerce/Models/ProductModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Cartservice {
  static Dio dio = Dio();
  static Future<List<Productmodel>> Getcarts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    List<dynamic> data = response.data["data"];
    return data.map((item) {
      return Productmodel.fromJson(item);
    }).toList();
  }

  static Future<void> AddProduct({
    required int productId,
    required num quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {'productId': productId, 'quantity': quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    
  }

  static Future<void> UpdateQuantity({
    required int productId,
    required num quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$productId",
      data: {'quantity': quantity},
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }

  static Future<void> DeleteProduct({required int productId}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$productId",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );
  }
}
