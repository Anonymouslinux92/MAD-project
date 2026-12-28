import 'package:flutter/material.dart';
import '../../data.dart';
import '../../routes.dart';
import 'add_customer_screen.dart';

class CustomerListScreen extends StatefulWidget {
  CustomerListScreen({super.key});

  @override
  State<CustomerListScreen> createState() => _CustomerListScreenState();
}

class _CustomerListScreenState extends State<CustomerListScreen> {
  Future<void> openAddScreen() async {
    final newCustomer = await Navigator.push<Customer>(
      context,
      MaterialPageRoute(builder: (context) => AddCustomerScreen()),
    );

    if (newCustomer != null) {
      setState(() {
        customers.add(newCustomer);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Customers')),
      body: ListView.builder(
        itemCount: customers.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text(customers[index].name),
            subtitle: Text(customers[index].phone),
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.payment,
                  arguments: customers[index]);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openAddScreen,
        child: Icon(Icons.add),
      ),
    );
  }
}
