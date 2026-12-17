import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryTile extends StatelessWidget {
  const GroceryTile({
    super.key,
    required this.grocery,
    this.isSelectionMode = false,
    this.isSelected = false,
    this.onLongPress,
    this.onCheckboxChanged,
  });

  final Grocery grocery;
  final bool isSelectionMode;
  final bool isSelected;
  final void Function()? onLongPress;
  final void Function(bool?)? onCheckboxChanged;

  @override
  Widget build(BuildContext context) {
    // Show the color square by default, or a Checkbox in selection mode
    Widget leadingWidget = Container(
      width: 20,
      height: 20,
      color: grocery.category.color,
    );

    if (isSelectionMode) {
      leadingWidget = Checkbox(
        value: isSelected,
        onChanged: onCheckboxChanged,
      );
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        leading: leadingWidget,
        title: Text(grocery.name),
        trailing: Text(grocery.quantity.toString()),
        onLongPress: onLongPress,
      ),
    );
  }
}
