import 'package:material_ui/material_ui.dart';

class CustomCartCard extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final double productPrice;
  final num quantity;
  final VoidCallback addquantity;
  final VoidCallback removequantity;
  final VoidCallback onDelte;
  const new({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.productPrice,
    required this.onDelte,
    required this.quantity,
    required this.addquantity,
    required this.removequantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: ListTile(
        leading: Image.network(imageUrl),
        title: Text(productName),
        subtitle: Text(productPrice.toString()),
        trailing: Container(
          width: 150,
          child: Row(
            mainAxisAlignment: .end,
            children: [
              Row(
                mainAxisAlignment: .end,
                children: [
                  IconButton(
                    onPressed: addquantity,
                    icon: Icon(Icons.add, color: Colors.green),
                  ),
                  Text(quantity.toString(), style: TextStyle(fontSize: 24)),
                  IconButton(
                    onPressed: removequantity,
                    icon: Icon(Icons.remove, color: Colors.amber),
                  ),
                ],
              ),
              IconButton(
                onPressed: onDelte,
                icon: Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
