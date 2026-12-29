
class Product {
  String id, name;
  double price;
  int stock;
  Product(this.id, this.name, this.price, this.stock);
}

class CartItem {
  Product product;
  int quantity;
  CartItem(this.product, this.quantity);
}

List<Product> products = [
  Product('1', 'Milk', 220, 20),
  Product('2', 'Bread', 150, 15),
  Product('3', 'Eggs (dozen)', 320, 10),
];

List<CartItem> cart = [];
