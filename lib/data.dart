import 'models/cart_item.dart';
import 'models/customer.dart';
import 'models/product.dart';
import 'models/receipt.dart';

export 'models/cart_item.dart';
export 'models/customer.dart';
export 'models/product.dart';
export 'models/receipt.dart';

List<Product> products = [
  Product('1', 'Milk', 220, 20),
  Product('2', 'Bread', 150, 15),
  Product('3', 'Eggs (dozen)', 320, 10),
];

List<CartItem> cart = [];

List<Customer> customers = [
  Customer('Ali Khan', '0300-1234567'),
  Customer('Sara Ahmed', '0321-7654321'),
];

List<Receipt> receipts = [];

Receipt completeSale(Customer customer, String paymentMethod) {
  final now = DateTime.now();
  final receipt = Receipt(
    id: now.millisecondsSinceEpoch.toString(),
    date: now,
    customer: customer,
    items: [for (final c in cart) CartItem(c.product, c.quantity)],
    paymentMethod: paymentMethod,
    total: cart.fold<double>(0, (sum, c) => sum + c.product.price * c.quantity),
  );
  for (final c in cart) {
    c.product.stock -= c.quantity;
  }
  receipts.add(receipt);
  cart.clear();
  return receipt;
}
