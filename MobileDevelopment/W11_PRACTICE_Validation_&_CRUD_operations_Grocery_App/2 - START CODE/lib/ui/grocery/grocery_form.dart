import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itenName = "";
  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");
  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";
  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  String quantity = "";
  bool get ShowQuatityMessage => quantity.isNotEmpty;
  bool get isQuantityValid {
    final value = int.tryParse(quantity);
    return value != null && value >= 5 && value <= 10;
  }

  String get quantityMessageText =>
      isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";
  Color get quantityMessageColor => isQuantityValid ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && isQuantityValid;
  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    final Grocery grocery = new Grocery(
      name: itenName,
      quantity: int.parse(quantity),
      category: itemCategory,
    );
    Navigator.pop<Grocery>(context, grocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itenName = newValue;
    });
  }

  void onQuantityChanged(String newValue) {
    setState(() {
      quantity = newValue;
    });
  }

  void onCategoryChanged(GroceryCategory? newCategory) {
    if (newCategory == null) return;
    setState(() {
      itemCategory = newCategory;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          // TODO Task 2.1 : add the quantity TextField (digits only) + its message
          TextField(
            decoration: InputDecoration(label: Text("Quantity")),
            onChanged: onQuantityChanged,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          if (ShowQuatityMessage)
            Text(
              quantityMessageText,
              style: TextStyle(color: quantityMessageColor),
            ),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: itemCategory,
            items: [
              for (GroceryCategory category in GroceryCategory.values)
                DropdownMenuItem<GroceryCategory>(
                  value: category,
                  child: Row(
                    children: [
                      Container(width: 15, height: 15, color: category.color),
                      const SizedBox(width: 10),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: onCategoryChanged,
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text('create'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
