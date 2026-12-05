import 'package:e_commerce/Models/ProductModel.dart';
import 'package:e_commerce/Services/ProductService.dart';
import 'package:material_ui/material_ui.dart';

class Productprovider extends ChangeNotifier {
  List<Productmodel>? products;
  List<Productmodel>? searchproducts;

  void GetProducts() async {
    products = await Productservice.getProducts();
    notifyListeners();
  }

  void SearchProducts({required String name}) async {
    searchproducts = await Productservice.SearchProducts(name: name);
    notifyListeners();
  }
}
