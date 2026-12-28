import 'package:flutter/material.dart';
import '../../data.dart';
import '../../utils/validators.dart';

class AddProductScreen extends StatefulWidget {
  AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    stockController.dispose();
    super.dispose();
  }

  void save() {
    if (formKey.currentState!.validate()) {
      products.add(Product(
        DateTime.now().millisecondsSinceEpoch.toString(),
        nameController.text.trim(),
        double.parse(priceController.text.trim()),
        int.parse(stockController.text.trim()),
      ));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Product')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration:  InputDecoration(labelText: 'Name'),
                validator: validateName,
              ),
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Price'),
                validator: (v) {
                  final n = double.tryParse((v ?? '').trim());
                  return n == null || n <= 0 ? 'Enter a valid price' : null;
                },
              ),
              TextFormField(
                controller: stockController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Stock'),
                validator: (v) {
                  final n = int.tryParse((v ?? '').trim());
                  return n == null || n < 0 ? 'Enter a valid stock' : null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: save, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
