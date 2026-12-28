import 'package:flutter/material.dart';

import '../../data.dart';

class ReceiptScreen extends StatelessWidget {
  final Receipt receipt;
  ReceiptScreen({super.key, required this.receipt});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Receipt')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('Receipt #${receipt.id}'),
          Text('Date: ${receipt.date.toString().substring(0, 16)}'),
          Text('Customer: ${receipt.customer.name} (${receipt.customer.phone})'),
          Text('Payment: ${receipt.paymentMethod}'),
          Divider(),
          for (final item in receipt.items)
            ListTile(
              title: Text(item.product.name),
              subtitle: Text('Rs ${item.product.price} x ${item.quantity}'),
              trailing: Text('Rs ${item.product.price * item.quantity}'),
            ),
          Divider(),
          Text('Total: Rs ${receipt.total}',
              style: Theme.of(context).textTheme.titleLarge),
        ],
      ),
    );
  }
}
