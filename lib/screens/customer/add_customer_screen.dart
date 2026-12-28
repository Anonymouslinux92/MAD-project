import 'package:flutter/material.dart';
import '../../models/customer.dart';
import '../../utils/validators.dart';

class AddCustomerScreen extends StatefulWidget {
   AddCustomerScreen({super.key});

  @override
  State<AddCustomerScreen> createState() => _AddCustomerScreenState();
}

class _AddCustomerScreenState extends State<AddCustomerScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void save() {
    if (formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        Customer(nameController.text.trim(), phoneController.text.trim()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Customer')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Name'),
                validator: validateName,
              ),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: 'Phone'),
                validator: validatePhone,
              ),
               SizedBox(height: 20),
              ElevatedButton(onPressed: save, child:Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
