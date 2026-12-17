import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

// Step 1 : create the Mode enum
enum Mode { normal, selection }

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() => _GroceryScreenState();
}

class _GroceryScreenState extends State<GroceryScreen> {
  // Step 1 : store the current mode
  Mode currentMode = Mode.normal;

  // Step 2 : store the list of selected grocery ids
  List<String> selectedIds = [];

  void onCreateGrocery() async {
    final Grocery? grocery = await showModalBottomSheet<Grocery>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const GroceryForm(),
    );
    if (grocery != null) {
      setState(() {
        widget.groceryService.addGrocery(grocery);
      });
    }
  }

  void onRemoveGrocery(Grocery grocery) {
    setState(() {
      widget.groceryService.removeGrocery(grocery.id);
    });
  }

  // Step 4 : switch to selection mode and select the item on long press
  void onLongPressGrocery(Grocery grocery) {
    setState(() {
      currentMode = Mode.selection;
      if (!selectedIds.contains(grocery.id)) {
        selectedIds.add(grocery.id);
      }
    });
  }

  // Step 6 : add or remove the item from selectedIds
  void onToggleGrocery(Grocery grocery) {
    setState(() {
      if (selectedIds.contains(grocery.id)) {
        selectedIds.remove(grocery.id);
      } else {
        selectedIds.add(grocery.id);
      }
    });
  }

  // Step 7 : delete all selected items and go back to normal mode
  void onDeleteSelected() {
    setState(() {
      for (String id in selectedIds) {
        widget.groceryService.removeGrocery(id);
      }
      selectedIds.clear();
      currentMode = Mode.normal;
    });
  }

  // Step 8 : clear selection and go back to normal mode
  void onCancelSelection() {
    setState(() {
      selectedIds.clear();
      currentMode = Mode.normal;
    });
  }

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));

    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: allGrocery.length,
        itemBuilder: (context, index) {
          Grocery grocery = allGrocery[index];

          GroceryTile tile = GroceryTile(
            grocery: grocery,
            isSelectionMode: currentMode == Mode.selection,
            isSelected: selectedIds.contains(grocery.id),
            onLongPress: () {
              onLongPressGrocery(grocery);
            },
            onCheckboxChanged: (value) {
              onToggleGrocery(grocery);
            },
          );

          // Step 5 : do not wrap in Dismissible while in selection mode
          if (currentMode == Mode.selection) {
            return tile;
          }

          return Dismissible(
            key: Key(grocery.id),
            onDismissed: (direction) {
              onRemoveGrocery(grocery);
            },
            child: tile,
          );
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    // Step 3 : pick the AppBar based on the current mode
    AppBar appBar;

    if (currentMode == Mode.selection) {
      appBar = AppBar(
        leading: IconButton(
          onPressed: onCancelSelection,
          icon: const Icon(Icons.close),
        ),
        title: Text('${selectedIds.length} selected'),
        actions: [
          IconButton(
            onPressed: onDeleteSelected,
            icon: const Icon(Icons.delete),
          ),
        ],
      );
    } else {
      appBar = AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(
            onPressed: onCreateGrocery,
            icon: const Icon(Icons.add),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: appBar,
      body: content,
    );
  }
}
