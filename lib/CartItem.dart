class Cartitem {
  final String name;
  final double price;
  final int quantity;
  Cartitem({required this.name,required this.price,required this.quantity});
   Cartitem copyWith({String? name, double? price, int? quantity}) {
    return Cartitem(
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }
}
