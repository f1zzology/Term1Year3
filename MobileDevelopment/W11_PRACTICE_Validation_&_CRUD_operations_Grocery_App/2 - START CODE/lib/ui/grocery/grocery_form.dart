import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

  // TODO Task 2.3 : add a getter isFormValid

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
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
            Text(quantityMessageText, style: TextStyle(color: quantityMessageColor)),

          // TODO Task 2.2 : add the category DropdownButton
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(onPressed: onCreate, child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
