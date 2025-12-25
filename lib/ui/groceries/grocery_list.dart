import 'package:flutter/material.dart';
import 'package:w13_quiz/ui/groceries/tab/grocery_allTab.dart';
import 'package:w13_quiz/ui/groceries/tab/grocery_searchTab.dart';
import '../../data/mock_grocery_repository.dart';
import '../../models/grocery.dart';
import 'grocery_form.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

enum GroceryTab { groceries , search }

class _GroceryListState extends State<GroceryList> {
  GroceryTab currentTab = GroceryTab.groceries;
  void onCreate() async {
    // Navigate to the form screen using the Navigator push
    Grocery? newGrocery = await Navigator.push<Grocery>(
      context,
      MaterialPageRoute(builder: (context) => const GroceryForm()),
    );
    if (newGrocery != null) {
      setState(() {
        dummyGroceryItems.add(newGrocery);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
        body: IndexedStack(
        index: currentTab.index,
        children: [
          GroceryAlltab(),
          GrocerySearchtab()
        ],
        
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTab.index,
        selectedItemColor: Colors.red,
        onTap: (index) {
          setState(() {
            currentTab = GroceryTab.values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_grocery_store),
            label: 'Groceries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search), 
            label: 'Search'),
         
        ],
      ),
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(width: 15, height: 15, color: grocery.category.color),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
