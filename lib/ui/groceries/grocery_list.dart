import 'package:flutter/material.dart';
import 'package:grocery/models/grocery.dart';
import 'package:grocery/ui/groceries/grocery_form.dart';
//import 'package:g1/GROCERIES/0%20-%20Start%20Code/models/grocery.dart';
import '../../data/mock_grocery_repository.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {




  void onCreate() async {
    // TODO-4 - Navigate to the form screen using the Navigator push 

    Grocery? newItem = await Navigator.push(
      context, 
      MaterialPageRoute(builder: (
        BuildContext context) => NewItem()
        ) 
      );

      if(newItem != null) {
        setState(() {
          dummyGroceryItems.add(newItem);  
        });
      }


  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (dummyGroceryItems.isNotEmpty) {

       // TODO-1 - Display groceries with an Item builder and  LIst Tile
      content = ListView.builder(
        itemCount: dummyGroceryItems.length,
        itemBuilder: (context, index) => GroceryItem(grocery:dummyGroceryItems[index],),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(
            onPressed: onCreate,
            icon: const Icon(Icons.add)
          )
        ],
      ),
      body: content,
    );
  }
}

class GroceryItem extends StatelessWidget {
  const GroceryItem({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
      // TODO-2 - Display groceries with an Item builder and  LIst Tile
    return ListTile(leading: Container(color: grocery.category.color,width: 15, height: 15,),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}
