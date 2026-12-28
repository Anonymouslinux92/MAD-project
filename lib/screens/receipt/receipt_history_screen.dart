import 'package:flutter/material.dart';

import '../../data.dart';
import '../../routes.dart';

class ReceiptHistoryScreen extends StatelessWidget {
  ReceiptHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Receipt History')),
      body: receipts.isEmpty
          ? Center(child: Text('No receipts yet'))
          : ListView.builder(
              itemCount: receipts.length,
              itemBuilder: (context, i) {
                final r = receipts[receipts.length - 1 - i];
                return ListTile(
                  title: Text(r.customer.name),
                  subtitle: Text(r.date.toString().substring(0, 16)),
                  trailing: Text('Rs ${r.total}'),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.receipt,
                      arguments: r),
                );
              },
            ),
    );
  }
}
