import 'package:e_commerce/Models/ProductModel.dart';
import 'package:e_commerce/Services/CartService.dart';
import 'package:material_ui/material_ui.dart';

class Cartprovider extends ChangeNotifier {
  List<Productmodel>? products;
  Future<void> Getcarts() async {
    products = await Cartservice.Getcarts();
    notifyListeners();
  }

  Future<void> AddProduct({required int productId}) async {
    await Cartservice.AddProduct(productId: productId, quantity: 1);
    notifyListeners();
  }

  Future<void> UpdateQuantity({
    required int productId,
    required num quantity,
  }) async {
    await Cartservice.UpdateQuantity(productId: productId, quantity: quantity);
    notifyListeners();
  }

  Future<void> DeleteProduct({required int productId}) async {
    await Cartservice.DeleteProduct(productId: productId);
    notifyListeners();
  }
}
