import 'package:flutter/material.dart';
import '../../data.dart';
import '../../routes.dart';

class CartScreen extends StatefulWidget {
  CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get total =>
      cart.fold(0, (sum, c) => sum + c.product.price * c.quantity);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart')),
      body: cart.isEmpty
          ? Center(child: Text('Cart is empty'))
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, i) {
                final item = cart[i];
                return ListTile(
                  title: Text(item.product.name),
                  subtitle:
                      Text('Rs ${item.product.price} x ${item.quantity}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.remove),
                        onPressed: () => setState(() {
                          if (item.quantity > 1) {
                            item.quantity--;
                          } else {
                            cart.removeAt(i);
                          }
                        }),
                      ),
                      Text('${item.quantity}'),
                      IconButton(
                        icon: Icon(Icons.add),
                        onPressed: item.quantity < item.product.stock
                            ? () => setState(() => item.quantity++)
                            : null,
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => setState(() => cart.removeAt(i)),
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(child: Text('Total: Rs $total')),
              ElevatedButton(
                onPressed: cart.isEmpty
                    ? null
                    : () =>
                        Navigator.pushNamed(context, AppRoutes.customers),
                child: Text('Checkout'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
