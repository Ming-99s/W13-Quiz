import 'package:flutter/material.dart';
import '../../../data/mock_grocery_repository.dart';
import '../../groceries/grocery_list.dart';
class GroceryAlltab extends StatelessWidget {
  const GroceryAlltab({super.key});


  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));
  if (dummyGroceryItems.isNotEmpty) {
    //  Display groceries with an Item builder and  LIst Tile
    content = ListView.builder(
      itemCount: dummyGroceryItems.length,
      itemBuilder: (context, index) =>
          GroceryTile(grocery: dummyGroceryItems[index]),
    );
  }
    return Container(
      child: content,
    );
  }
}