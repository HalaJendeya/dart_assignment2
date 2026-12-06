import 'package:shopping_system/cart.dart';
import 'package:shopping_system/product.dart';

class Checkout extends Cart {

  // Tax rate
  final double _taxRate = 0.10;
  double get taxAmount => cartTotal * _taxRate;


  // Computed variable to calculate the final total
  double get total => cartTotal + taxAmount;


  // Method to print all products in the cart
  void printProducts() {
    for (Product product in products) {
      product.showAll();
    }
  }

  // Method to print the cart total
  void printCartTotal() {
    print("Cart Total: $cartTotal");
  }

  // Method to print the tax amount
  void printTax() {
    print("Tax: ${taxAmount.toStringAsFixed(2)}");
  }

  // Method to print the final total
  void printTotal() {
    print("Total: $total");
  }
}