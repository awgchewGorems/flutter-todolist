import 'package:flutter/material.dart';
import 'package:shopping_cart_app/CartItem.dart';

class ShoppingCart extends StatefulWidget {
  const ShoppingCart({super.key});

  @override
  State<ShoppingCart> createState() => _ShoppingCartState();
}

class _ShoppingCartState extends State<ShoppingCart> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

  List<Cartitem> cartItems = [
    Cartitem(name: 'Apple', price: 1.99, quantity: 2),
    Cartitem(name: "Orange", price: 33.2, quantity: 8),
    Cartitem(name: 'Milk', price: 25, quantity: 2),
  ];

  void _updateQuantity(int index, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        cartItems.removeAt(index);
      } else {
        cartItems[index] =
            cartItems[index].copyWith(quantity: newQuantity);
      }
    });
  }

  void _addItem(Cartitem item) {
    setState(() {
      final existingItem = cartItems.indexWhere((i) => i.name == item.name);
      if (existingItem != -1) {
        cartItems[existingItem] = cartItems[existingItem]
            .copyWith(quantity: cartItems[existingItem].quantity + item.quantity);
      } else {
        cartItems.add(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text('\$${item.price.toStringAsFixed(2)} each'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () =>
                              _updateQuantity(index, item.quantity - 1)),
                      Text(item.quantity.toString()),
                      IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () =>
                              _updateQuantity(index, item.quantity + 1)),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _globalKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Name"),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Name is required';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: priceController,
                    decoration: const InputDecoration(labelText: "Price"),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Price is required';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: quantityController,
                    decoration: const InputDecoration(labelText: "Quantity"),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Quantity is required';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Enter a valid integer';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_globalKey.currentState!.validate()) {
            final newItem = Cartitem(
              name: nameController.text,
              price: double.parse(priceController.text),
              quantity: int.parse(quantityController.text),
            );
            _addItem(newItem);
            nameController.clear();
            priceController.clear();
            quantityController.clear();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
