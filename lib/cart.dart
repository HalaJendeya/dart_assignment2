import 'package:shopping_system/product.dart';

class Cart {
  // Array of type Product to store products
  List<Product> products = [];

  // Method to add a product to the cart
  void addProduct(Product product) {
    for (Product item in products) {
      if (item.id == product.id) {
        item.quantity++;
        return;
      }
    }

    products.add(product);
  }

  // Method to get the number of products in the cart
  int get productCount => products.length;

  // Method to calculate the total price of all products
  double get cartTotal {
    double total = 0.0;

    // Loop through all the products in the list
    for (Product product in products) {
      total += product.price * product.quantity;
    }

    return total;
  }

  // Method to remove a product from the cart
  void removeProduct(Product product) {
    for (Product item in products) {
      if (item.id == product.id) {
        item.quantity--;

        if (item.quantity == 0) {
          products.remove(item);
        }

        return;
      }
    }
  }

  // Method to remove all products from the cart
  void clearCart() {
    products.clear();
  }
}