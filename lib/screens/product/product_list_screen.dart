import 'package:flutter/material.dart';
import '../../data.dart';
import '../cart/cart_screen.dart';
import 'add_product_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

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

  Future<void> open(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final list = products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => open(const CartScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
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
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => addToCart(list[i]),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => open(const AddProductScreen()),
        child: const Icon(Icons.add),
      ),
    );
  }
}
