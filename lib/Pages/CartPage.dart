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
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: value.products!.length,
                          itemBuilder: (context, index) {
                            final product = value.products![index];

                            return CustomCartCard(
                              imageUrl: product.image,
                              productName: product.name,
                              productPrice: product.price,
                              quantity: product.quantity ?? 1,
                              onDelte: () async {
                                await value.DeleteProduct(
                                  productId: product.id,
                                );
                                await value.Getcarts();

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Deleted Successfully"),
                                  ),
                                );
                              },
                              addquantity: () async {
                                await value.UpdateQuantity(
                                  productId: product.id,
                                  quantity: (product.quantity ?? 1) + 1,
                                );
                                await value.Getcarts();
                              },
                              removequantity: () async {
                                if ((product.quantity ?? 1) > 1) {
                                  await value.UpdateQuantity(
                                    productId: product.id,
                                    quantity: (product.quantity ?? 1) - 1,
                                  );
                                  await value.Getcarts();
                                }
                              },
                            );
                          },
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(20),
                        color: Colors.teal,
                        child: Text(
                          "Total Price: ${value.totalPrice}",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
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
