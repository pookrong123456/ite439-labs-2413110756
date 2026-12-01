// ============================================================
// L02 · Lab ส่วนที่ 1 — OOP ใน Dart (L02/week02_oop.dart)
// ชื่อ-สกุล: ______________________  รหัสนักศึกษา: ____________
// ============================================================
//
// รันใน terminal ของ VS Code (โฟลเดอร์นอกสุดของ repo):
//   PS C:\src\projects\ite439-labs-<รหัส>> dart run L02\week02_oop.dart
// เครื่องรันไม่ได้: ทำบน https://dartpad.dev แล้วคัดลอกโค้ดทั้งไฟล์กลับมาวางที่นี่ก่อน commit
// ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L02: ทำข้อ 1 เสร็จ"
// ส่วนนี้มี 3 ข้อ ทุกคนต้องทำ · ทำตามลำดับ ข้อ 1 → 2 → 3
//
// ห้ามแก้โค้ดใน main() — อาจารย์ใช้ผลลัพธ์จากตรงนี้ตรวจ
// ทำทีละข้อแล้วรันได้ทุกข้อ: บรรทัดทดสอบของข้อ 2 และข้อ 3 ปิดไว้ด้วย //
//   ทำข้อนั้นเสร็จแล้ว ลากเลือกเฉพาะบรรทัดโค้ดใต้หัว ===== ของข้อนั้น (เริ่มที่ print('--- ข้อ ...') › กด Ctrl + /
//   เครื่องหมาย // หน้าบรรทัดจะหายไป แล้วรัน · เลือกผิดจนขึ้นเส้นแดง กด Ctrl + Z ย้อนกลับ1

void main() {
  // ===== ข้อ 1 =====
  print('--- ข้อ 1 ---');
  final mouse = Product(id: 'p1', name: 'เมาส์ไร้สาย', price: 590);
  print(mouse);
  print('--- ข้อ 2 ---');
  final laptop = Product(id: 'p2', name: 'แล็ปท็อป', price: 32900, stock: 3);
  print(laptop.isInStock);        // true
  print(mouse.isInStock);         // false  (stock ไม่ได้ใส่ ค่าเริ่มต้นคือ 0)
  print(mouse.shippingLabel());   // ค่าส่ง 50 บาท
  print(laptop.shippingLabel());  // ส่งฟรี
   print('--- ข้อ 3 ---');
  final book = Book(
   id: 'b1',
    name: 'เรียน Flutter ใน 14 สัปดาห์',
    price: 450,
    stock: 10,
    author: 'สมชาย',
  );
   print(book.isInStock);          // true  (สืบทอดมาจาก Product)
   final cart = <Product>[mouse, laptop, book];
   for (final item in cart) {
     print('${item.name} → ${item.shippingLabel()}');
   }
}


class Product {
  final String id;
  final String name;
  final double price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  @override
  String toString() =>  'Product($id) $name ${price.toStringAsFixed(2)} บาท'; 


bool get isInStock => stock > 0;

// Method
String shippingLabel() {
  return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
}
  
}


class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String shippingLabel() {
    return 'ส่งฟรีทุกกรณี (หนังสือ)';
  }
}



