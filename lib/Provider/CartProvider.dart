import 'package:e_commerce/Models/ProductModel.dart';
import 'package:e_commerce/Services/CartService.dart';
import 'package:material_ui/material_ui.dart';

class Cartprovider extends ChangeNotifier {
  List<Productmodel>? products;

  double totalPrice = 0;
  Future<void> Getcarts() async {
    calcPrice();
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

  void calcPrice() {
    totalPrice = 0;

    if (products == null || products!.isEmpty) {
      return;
    }

    for (var product in products!) {
      totalPrice += product.price * (product.quantity ?? 1);
    }
  }
}
