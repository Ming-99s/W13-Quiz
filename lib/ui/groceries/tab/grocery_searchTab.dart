import 'package:flutter/material.dart';
import '../../../data/mock_grocery_repository.dart';
import '../../groceries/grocery_list.dart';

class GrocerySearchtab extends StatefulWidget {
  const GrocerySearchtab({super.key});

  @override
  State<GrocerySearchtab> createState() => _GrocerySearchtabState();
}

class _GrocerySearchtabState extends State<GrocerySearchtab> {
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    // // final nameController = TextEditingController();
    // content = ListView.builder(
    //   itemCount: dummyGroceryItems.length,
    //   itemBuilder: (context, index) =>
    //       GroceryTile(grocery: dummyGroceryItems[index]),
    // );

    void search(){
      setState(() {
        // content = ListView.builder(
        //   itemCount: dummyGroceryItems.length,
        //   itemBuilder: (context, index) => 
        //     GroceryTile(grocery: dummyGroceryItems[index]),
          
        //   );
      });

    }
    
    
    
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            child: TextField(
              // controller: nameController ,
              decoration: const InputDecoration(label: Text('Name')),
              onChanged: search ,
            ),
          ),
          Expanded(
            child: content
          )

        ],

      ),
    );
  }
}