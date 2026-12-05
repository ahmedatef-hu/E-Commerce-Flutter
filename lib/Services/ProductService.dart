import 'package:dio/dio.dart';
import 'package:e_commerce/Models/ProductModel.dart';

class Productservice {
  static Future<List<Productmodel>> getProducts() async {
    Dio dio = Dio();
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/products",
    );
    List<dynamic> data = response.data['data'];

    return data.map((product) => Productmodel.fromJson(product)).toList();
  }

  static Future<List<Productmodel>> SearchProducts({
    required String name,
  }) async {
    List<Productmodel> products = await getProducts();
    return products.where((product) {
      return product.name.toLowerCase().contains(name.toLowerCase());
    }).toList();
  }
}
