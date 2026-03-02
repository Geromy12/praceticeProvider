import 'package:flutter/material.dart';
import 'package:test/models/item.dart';

class Product{
  Item item;
  int qty;

  Product({
    required this.item,
    this.qty = 1
  });
}

class Cart extends ChangeNotifier{
  List<Product> _prod = [];
  List<Product> get items => _prod;

  void add(Product item){
    _prod.add(item);
    notifyListeners();
  }

  int get quantity{
    int total = 0;
    _prod.forEach((e)=> total += e.qty);

    return total;
  }
}