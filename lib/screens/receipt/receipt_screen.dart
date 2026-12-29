import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data.dart';

// 220.0 -> "Rs 220"
String formatMoney(double amount) {
  final isWhole = amount == amount.roundToDouble();
  return 'Rs ${amount.toStringAsFixed(isWhole ? 0 : 2)}';
}

// "2026-12-29 17:05"
String formatDate(DateTime date) => date.toString().substring(0, 16);

class ReceiptScreen extends StatelessWidget {
  final Receipt receipt;
  const ReceiptScreen({super.key, required this.receipt});

  // Plain text version of the receipt, for WhatsApp or SMS
  String receiptText() {
    final lines = [
      'SmartShop',
      'Receipt #${receipt.id}',
      'Date: ${formatDate(receipt.date)}',
      'Customer: ${receipt.customer.name}',
      '',
      for (final item in receipt.items)
        '${item.product.name}: ${item.quantity} x '
            '${formatMoney(item.product.price)} = '
            '${formatMoney(item.product.price * item.quantity)}',
      '',
      'Total: ${formatMoney(receipt.total)}',
      'Payment: ${receipt.paymentMethod}',
    ];
    return lines.join('\n');
  }

  Future<void> copyReceipt(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: receiptText()));
    messenger.showSnackBar(const SnackBar(content: Text('Receipt copied')));
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Receipt'),
        actions: [
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: 'Copy receipt',
            onPressed: () => copyReceipt(context),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('SmartShop',
              textAlign: TextAlign.center, style: textTheme.headlineSmall),
          const SizedBox(height: 16),
          Text('Receipt #${receipt.id}'),
          Text('Date: ${formatDate(receipt.date)}'),
          Text('Customer: ${receipt.customer.name} (${receipt.customer.phone})'),
          Text('Payment: ${receipt.paymentMethod}'),
          const Divider(height: 32),
          for (final item in receipt.items)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.product.name),
              subtitle: Text(
                  '${formatMoney(item.product.price)} x ${item.quantity}'),
              trailing:
                  Text(formatMoney(item.product.price * item.quantity)),
            ),
          const Divider(height: 32),
          Row(
            children: [
              Expanded(child: Text('Total', style: textTheme.titleLarge)),
              Text(formatMoney(receipt.total), style: textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Thank you for shopping!', textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
