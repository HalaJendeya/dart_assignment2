class Product {
  // Private variables
  final String _id;
  final String _name;
  final double _price;
  int _quantity;

  // Getters
  String get id => _id;

  String get name => _name;

  double get price => _price;

  int get quantity => _quantity;

  // Setter
  set quantity(int value) {
    _quantity = value;
  }

  // Constructor
  Product({
    required String id,
    required String name,
    required double price,
    required int quantity,
  }) : _id = id,
       _name = name,
       _price = price,
       _quantity = quantity;

  // Method to print all details
  void showAll() {
    print(
      "Product ID: $_id, Name: $_name, Price: $_price, Quantity: $_quantity",
    );
  }
}
