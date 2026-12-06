import 'package:shopping_system/product.dart';
import 'package:shopping_system/checkout.dart';

void main() {
  // Create products
  Product product1 = Product(id: "1", name: "Book", price: 20.0, quantity: 2);

  Product product2 = Product(id: "2", name: "Pen", price: 5.0, quantity: 3);

  Product product3 = Product(id: "3", name: "Bag", price: 15, quantity: 2);

  // Create a checkout object
  Checkout checkout = Checkout();

  // Add products to the cart
  checkout.addProduct(product1);
  checkout.addProduct(product2);
  checkout.addProduct(product3);

  // Add an existing product
  checkout.addProduct(product1);

  // Print all products
  print("Products in the cart:");
  checkout.printProducts();

  // Print the number of products
  print("Product Count: ${checkout.productCount}");

  // Remove one quantity of a product
  checkout.removeProduct(product2);

  print("\nProducts after removing a product:");
  checkout.printProducts();

  // Print checkout details
  print("\nCheckout Details:");
  checkout.printCartTotal();
  checkout.printTax();
  checkout.printTotal();

  // Clear the cart
  checkout.clearCart();

  print("\nAfter clearing the cart:");
  print("Product Count: ${checkout.productCount}");
  checkout.printCartTotal();
}
