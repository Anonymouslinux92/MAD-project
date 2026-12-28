import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../data.dart';
import '../../routes.dart';

class ProductListScreen extends StatefulWidget {
  ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String query = '';

  void addToCart(Product p) {
    final i = cart.indexWhere((c) => c.product.id == p.id);
    final inCart = i == -1 ? 0 : cart[i].quantity;
    String message = '${p.name} added';

    if (inCart >= p.stock) {
      message = 'Not enough stock';
    } else if (i == -1) {
      cart.add(CartItem(p, 1));
    } else {
      cart[i].quantity++;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> open(String route) async {
    await Navigator.pushNamed(context, route);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final list = products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Products'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () => open(AppRoutes.cart),
          ),
          IconButton(
            icon: Icon(Icons.receipt_long),
            onPressed: () => open(AppRoutes.receiptHistory),
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              cart.clear();
              FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                  labelText: 'Search', prefixIcon: Icon(Icons.search)),
              onChanged: (v) => setState(() => query = v),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) => ListTile(
                title: Text(list[i].name),
                subtitle:
                    Text('Rs ${list[i].price}  |  Stock: ${list[i].stock}'),
                trailing: IconButton(
                  icon: Icon(Icons.add_shopping_cart),
                  onPressed: () => addToCart(list[i]),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => open(AppRoutes.addProduct),
        child: Icon(Icons.add),
      ),
    );
  }
}
