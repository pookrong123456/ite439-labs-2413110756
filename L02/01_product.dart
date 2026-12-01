
class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;
  
  //constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  // shoppingLabel() method
  String shoppingLabel() {
    return price >=1000? 'ส่งฟรี' : 'ค่าจัดส่ง 50 บาท';
  }

  //toString() method
  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  // getter method
  bool get isInStock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

} // end class Product

class Book extends Product {
  final String author;
  Book({
    required super.id ,
    required super.name ,
    required super.price ,
    super.stock,
    required this.author,
  });

  @override
  String toString() => 'ส่งฟรีทุกกรณี';
}// end class Book

void main() {
  final mouse = Product(id: 'p1', name: 'Mouse', price: 590);
  final laptop = Product(id: 'p2', name: 'Asus', price: 32000, stock: 10);

  


  print(mouse.name); // Mouse
  print(laptop.price); // 32000.0
  print(mouse.stock); // 0

  print(mouse); // Product(p1) Mouse 590.00 บาท
  print(laptop.shoppingLabel()); // ส่งฟรี

  print(mouse.isInStock); // false
  print(laptop.priceWithVat); // 34240.00

  final book = Book(
    id: 'b1', 
    name: 'Dart Programming', 
    price: 450, 
    stock: 5, 
    author: 'John Doe'
    );

    print(book.isInStock); // true
    final cart = <Product>[mouse, laptop, book]; 
    for(final item in cart) {
      print('${item.name} -> ${item.shoppingLabel()}');
    }
}

