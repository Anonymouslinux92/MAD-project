import 'package:flutter/material.dart';
import '../../data.dart';
import '../../routes.dart';

class PaymentScreen extends StatefulWidget {
  final Customer customer;
   PaymentScreen({super.key, required this.customer});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final List<String> methods = ['Cash', 'Card', 'Wallet'];
  String selected = 'Cash';

  void confirm() {
    if (cart.isEmpty) return;
    final receipt = completeSale(widget.customer, selected);
    final navigator = Navigator.of(context);
    navigator.popUntil((route) => route.isFirst); // back to Products
    navigator.pushNamed(AppRoutes.receipt, arguments: receipt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Payment Method')),
      body: Column(
        children: [
          ListTile(
            title: Text(widget.customer.name),
            subtitle: Text(widget.customer.phone),
          ),
          Divider(),
          for (final method in methods)
            ListTile(
              title: Text(method),
              trailing: selected == method
                  ? Icon(Icons.check_circle)
                  : Icon(Icons.circle_outlined),
              onTap: () {
                setState(() {
                  selected = method;
                });
              },
            ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: confirm, child: Text('Confirm')),
        ],
      ),
    );
  }
}
