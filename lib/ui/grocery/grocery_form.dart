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
  String quantityText = "";

  bool get showMessage => itenName.isNotEmpty;
  bool get isValueValid => itenName.length >= 5 && itenName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  int? get quantity => int.tryParse(quantityText.trim());
  bool get quantityMessage => quantityText.isNotEmpty;
  bool get isQuantityValid =>
      quantity != null && quantity! >= 5 && quantity! <= 10;
  String get quantityMessageText =>
      isQuantityValid ? "Valid" : "Quantity must be between 5 and 10";
  Color get quantityColor => isQuantityValid ? Colors.green : Colors.red;

  // TODO Task 2.2 : add the selected category state
  GroceryCategory selectedCategory = GroceryCategory.carbs;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isQuantityValid && isValueValid;
  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    final newGrocery = Grocery(
        name: itenName, quantity: quantity!, category: selectedCategory);
    //  2 - Send it back to the GroceryScreen and close the form
    Navigator.pop(context, newGrocery);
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
            decoration: const InputDecoration(label: Text('Quantity')),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (value) {
              setState(() {
                quantityText = value;
              });
            },
          ),
          if (quantityMessage)
            Text(quantityMessageText, style: TextStyle(color: quantityColor)),

          // TODO Task 2.2 : add the category DropdownButton
          DropdownButton<GroceryCategory>(
            value: selectedCategory,
            items: [
              for (final category in GroceryCategory.values)
                DropdownMenuItem<GroceryCategory>(
                  value: category,
                  child: Row(
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        color: category.color,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: (GroceryCategory? value) {
              if (value != null) {
                setState(() {
                  selectedCategory = value;
                });
              }
            },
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
                  child: Text("Create")),
            ],
          ),
        ],
      ),
    );
  }
}
