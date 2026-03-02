import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test/models/cart.dart';
import 'package:test/models/item.dart';
import 'package:test/screens/listScreen.dart';

void main(){
  runApp(test());
}

class test extends StatelessWidget {
  const test({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=> Items()),
        ChangeNotifierProvider(create: (context)=> Cart())
      ],
      child: MaterialApp(
        home: listScreen(),
      ));
  }
}