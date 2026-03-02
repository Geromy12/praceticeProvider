import 'package:flutter/material.dart';
import 'package:realm/realm.dart';
part 'item.realm.dart';

@RealmModel()
class _Item{
  late String name;
  late double price;
  bool isFave = false;
}

class Items extends ChangeNotifier{
  late Realm _realm;
  late RealmResults<Item> _item;

  Items(){
    var config = Configuration.local([Item.schema]);
    _realm = Realm(config);
    _item = _realm.all<Item>();
  }
  RealmResults<Item> get items => _item;

  void add(String name, double price){
    _realm.write((){
      var data = Item(name, price);
      _realm.add(data);
    });
    notifyListeners();
  }
  
  void delete(Item item){
    _realm.write((){
      _realm.delete(item);
    });
    notifyListeners();
  }
  
  void isFav(Item item){
    _realm.write((){
      item.isFave = !item.isFave;
      _realm.add(item, update: true);
    });
    notifyListeners();
  }

  void update(String name, double price ,Item item){
    _realm.write((){
      item.name = name;
      item.price = price;
      _realm.add(item, update: true);
    });
    notifyListeners();
  }
}