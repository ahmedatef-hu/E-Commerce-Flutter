import 'package:e_commerce/Components/CustomProductCard.dart';
import 'package:e_commerce/Pages/CartPage.dart';
import 'package:e_commerce/Provider/CartProvider.dart';
import 'package:e_commerce/Provider/ProductProvider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    Cartprovider cartproviderObj = Provider.of<Cartprovider>(context);
    Productprovider productproviderObj = Provider.of<Productprovider>(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Colors.teal),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 50, bottom: 20),
              child: Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  Text(
                    "Products",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                  Container(
                    width: 200,
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white),
                        ),
                        labelText: "Search",
                        labelStyle: TextStyle(color: Colors.white),
                      ),
                      onSubmitted: (value) {
                        productproviderObj.SearchProducts(name: value);
                      },
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartPage()),
                      );
                    },
                    icon: Icon(
                      Icons.shopping_cart,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
                padding: EdgeInsets.symmetric(vertical: 30, horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Consumer<Productprovider>(
                  builder: (context, value, child) {
                    if (value.searchproducts == null) {
                      value.GetProducts();
                      return Center(child: CircularProgressIndicator());
                    } else if (value.searchproducts!.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 70,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 15),
                            Text(
                              "No Products Found",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              "Try searching with another name",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return GridView.builder(
                        itemCount: value.searchproducts!.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                        ),
                        itemBuilder: (context, index) {
                          value.searchproducts![index].quantity = 1;
                          final product = value.searchproducts![index];
                          return Customproductcard(
                            imageUrl: product.image,
                            productName: product.name,
                            productDescription: product.description,
                            productPrice: product.price,
                            onPressed: () async {
                              cartproviderObj.AddProduct(
                                productId: value.searchproducts![index].id,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Added Succeffly")),
                              );
                              await cartproviderObj.Getcarts();
                            },
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
