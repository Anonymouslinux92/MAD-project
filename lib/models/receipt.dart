import 'cart_item.dart';
import 'customer.dart';

class Receipt {
  final String id;
  final DateTime date;
  final Customer customer;
  final List<CartItem> items;
  final String paymentMethod;
  final double total;

  Receipt({
    required this.id,
    required this.date,
    required this.customer,
    required this.items,
    required this.paymentMethod,
    required this.total,
  });
}
