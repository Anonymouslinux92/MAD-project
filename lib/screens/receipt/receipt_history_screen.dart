import 'package:flutter/material.dart';

import '../../data.dart';
import '../../routes.dart';
import 'receipt_screen.dart';

class ReceiptHistoryScreen extends StatefulWidget {
  const ReceiptHistoryScreen({super.key});

  @override
  State<ReceiptHistoryScreen> createState() => _ReceiptHistoryScreenState();
}

class _ReceiptHistoryScreenState extends State<ReceiptHistoryScreen> {
  final List<String> filters = ['All', 'Cash', 'Card', 'Wallet'];
  String query = '';
  String selected = 'All';

  // Newest first, matching the search text and the payment filter
  List<Receipt> get results {
    final q = query.trim().toLowerCase();
    return receipts.reversed.where((r) {
      final matchesText =
          r.customer.name.toLowerCase().contains(q) || r.id.contains(q);
      final matchesMethod = selected == 'All' || r.paymentMethod == selected;
      return matchesText && matchesMethod;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = results;

    return Scaffold(
      appBar: AppBar(title: const Text('Receipt History')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                  labelText: 'Search customer or receipt no.',
                  prefixIcon: Icon(Icons.search)),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final filter in filters)
                ChoiceChip(
                  label: Text(filter),
                  selected: selected == filter,
                  onSelected: (_) => setState(() => selected = filter),
                ),
            ],
          ),
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: Text(receipts.isEmpty
                        ? 'No receipts yet'
                        : 'No receipts found'),
                  )
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final r = list[i];
                      return ListTile(
                        leading: const Icon(Icons.receipt_long),
                        title: Text(r.customer.name),
                        subtitle:
                            Text('${formatDate(r.date)}  |  ${r.paymentMethod}'),
                        trailing: Text(formatMoney(r.total)),
                        onTap: () => Navigator.pushNamed(
                            context, AppRoutes.receipt,
                            arguments: r),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
