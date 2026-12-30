import 'package:flutter/material.dart';
import '../../models/cart_item.dart';
import '../../models/customer.dart';
import '../../models/receipt.dart';
import '../../data.dart';
import '../receipt/receipt_screen.dart';

class PaymentScreen extends StatefulWidget {
  final Customer customer;
  const PaymentScreen({super.key, required this.customer});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<String> methods = ['Cash', 'Card', 'Wallet'];
  String selected = 'Cash';

  double get totalAmount =>
      cart.fold<double>(0, (sum, c) => sum + c.product.price * c.quantity);

  void confirm() {
    final total = totalAmount;
    final itemsCopy = List<CartItem>.from(cart);
    final receipt = Receipt(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      customer: widget.customer,
      items: itemsCopy,
      paymentMethod: selected,
      total: total,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$selected payment selected for ${widget.customer.name} (Rs. ${total.toStringAsFixed(0)})',
        ),
      ),
    );
    if (!receipts.contains(receipt)) {
      receipts.add(receipt);
    }
    cart.clear();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ReceiptScreen(receipt: receipt)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Method')),
      body: Column(
        children: [
          ListTile(
            title: Text(widget.customer.name),
            subtitle: Text(widget.customer.phone),
          ),
          ListTile(
            title: const Text('Total Amount'),
            trailing: Text('Rs. ${totalAmount.toStringAsFixed(0)}'),
          ),
          const Divider(),
          for (final method in methods)
            ListTile(
              title: Text(method),
              trailing: selected == method
                  ? const Icon(Icons.check_circle)
                  : const Icon(Icons.circle_outlined),
              onTap: () {
                setState(() {
                  selected = method;
                });
              },
            ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: confirm, child: const Text('Confirm')),
        ],
      ),
    );
  }
}
