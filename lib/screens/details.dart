import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:test/models/item.dart';

class Deatils extends StatelessWidget {

   Deatils({super.key, required this.item});
  final Item item;
  var nameCtrl = TextEditingController();
  var priceCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameCtrl.text = item.name;
    priceCtrl.text = item.price.toString();

    return Scaffold(
      appBar: AppBar(
        title: Text("Details"),
        actions: [
          Consumer<Items>(
            builder: (context, prod, child) => IconButton(
              onPressed: () => isFave(context),
              icon: item.isFave
                  ? Icon(Icons.favorite, color: Colors.red)
                  : Icon(Icons.favorite_outline),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Name"),
              ),
            ),
            Gap(10),
            TextField(
              controller: priceCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Price"),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(onPressed: ()=> updateItem(context), child: Text("Update")),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void isFave(BuildContext ctx) {
    var data = Provider.of<Items>(ctx, listen: false);
    data.isFav(item);
  }
  
  void updateItem(BuildContext ctx,) {
    var data = Provider.of<Items>(ctx, listen: false);
    data.update(nameCtrl.text, double.parse(priceCtrl.text), item);
    Navigator.of(ctx).pop();
  }
}
