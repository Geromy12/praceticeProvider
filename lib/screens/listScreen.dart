import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test/models/cart.dart';
import 'package:test/models/item.dart';
import 'package:test/screens/details.dart';

class listScreen extends StatelessWidget {
  listScreen({super.key});

  var nameCtrl = TextEditingController();
  var priceCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        actions: [
          Consumer<Cart>(
            builder: (context, cart, child) => Stack(
              children: [
                Icon(Icons.shopping_cart),
                Positioned(
                  right: 0,
                  left: 0,
                  child: Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: .circular(50),
                    ),
                    child: Center(
                      child: Text(
                        cart.quantity > 99 ? "99+" : cart.quantity.toString(),
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Consumer<Items>(
        builder: (context, item, child) => ListView.builder(
          itemCount: item.items.length,
          itemBuilder: (_, index) {
            var data = item.items[index];
            return Dismissible(
              key: UniqueKey(),
              onDismissed: (direction) => deleteItem(data, context),
              child: Card(
                child: ListTile(
                  onTap: ()=> Navigator.of(context).push(
                    MaterialPageRoute(builder: (_)=> Deatils(item: data,))
                  ),
                  title: Text(data.name),
                  subtitle: Text(data.price.toString()),
                  trailing: Row(
                    mainAxisSize: .min,
                    children: [
                      IconButton(
                        onPressed: () {
                          var fav = Provider.of<Items>(context, listen: false);
                          fav.isFav(data);
                        },
                        icon: data.isFave
                            ? Icon(Icons.favorite, color: Colors.red)
                            : Icon(Icons.favorite_outline),
                      ),
                      IconButton(
                        onPressed: () {
                          var cart = Provider.of<Cart>(context, listen: false);
                          var item = Product(item: data, qty: 30);
                          cart.add(item);
                        },
                        icon: Icon(Icons.shopping_cart),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => addItem(context),
        child: Icon(Icons.add),
      ),
    );
  }

  void addItem(BuildContext ctx) {
    showDialog(
      context: ctx,
      builder: (_) {
        return AlertDialog(
          title: Text("Add"),
          content: Column(
            mainAxisSize: .min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Name"),
                ),
              ),
              TextField(
                controller: priceCtrl,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Price"),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                var data = Provider.of<Items>(ctx, listen: false);
                data.add(nameCtrl.text, double.parse(priceCtrl.text));
                Navigator.of(ctx).pop();
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void deleteItem(Item i, BuildContext ctx) {
    var data = Provider.of<Items>(ctx, listen: false);
    data.delete(i);
  }
}
