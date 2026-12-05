import 'package:e_commerce/Components/CustomCartCard.dart';
import 'package:e_commerce/Provider/CartProvider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    Cartprovider cartproviderObj = Provider.of<Cartprovider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Cart", style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          Expanded(
            child: Consumer<Cartprovider>(
              builder: (context, value, child) {
                if (value.products == null) {
                  value.Getcarts();
                  return Center(child: CircularProgressIndicator());
                } else if (value.products!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 15),
                        Text(
                          "Your Cart Is Empty",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Add some products to your cart",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                } else {
                  return ListView.builder(
                    itemCount: value.products?.length,
                    itemBuilder: (context, index) => CustomCartCard(
                      imageUrl: cartproviderObj.products![index].image,
                      productName: cartproviderObj.products![index].name,
                      productPrice: cartproviderObj.products![index].price,
                      quantity: cartproviderObj.products?[index].quantity ?? 1,
                      onDelte: () {
                        value.DeleteProduct(
                          productId: cartproviderObj.products![index].id,
                        );
                        value.Getcarts();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Deleted Succeffly")),
                        );
                      },
                      addquantity: () {
                        value.UpdateQuantity(
                          productId: cartproviderObj.products![index].id,
                          quantity:
                              cartproviderObj.products![index].quantity! + 1,
                        );
                        value.Getcarts();
                      },
                      removequantity: () {
                        value.UpdateQuantity(
                          productId: cartproviderObj.products![index].id,
                          quantity:
                              cartproviderObj.products![index].quantity! - 1,
                        );
                        value.Getcarts();
                      },
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
