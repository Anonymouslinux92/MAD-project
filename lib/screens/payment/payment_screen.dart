import 'package:flutter/material.dart';
import '../../models/customer.dart';
import '../../data.dart';
class PaymentScreen extends StatefulWidget {
  final Customer customer;
  const PaymentScreen({super.key, required this.customer});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<String> methods = ['Cash', 'Card', 'Wallet'];
  String selected = 'Cash';

  void confirm() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$selected payment selected for ${widget.customer.name}'),
      ),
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
            trailing: Text(
              'Rs. ${cart.fold<double>(0, (sum, c) => sum + c.product.price * c.quantity).toStringAsFixed(0)}',
            ),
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
