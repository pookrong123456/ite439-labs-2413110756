//ข้อ 1: class Product (สไลด์ 10–14)

//ประกาศ field 4 ตัวด้วย final: id (String), name (String), price (double), stock (int)
//constructor ใช้ { } แบบ named: id, name, price ใส่ required ส่วน stock ไม่ต้อง required และตั้งค่าเริ่มต้นเป็น 0 (ดูสไลด์ 10 ข้อ ③④)
//toString() ต้องมี @override นำหน้า และคืนข้อความรูปแบบ Product(id) ชื่อ ราคา บาท ราคาทศนิยม 2 ตำแหน่งใช้ price.toStringAsFixed(2) (สไลด์ 13–14)
//ถ้าได้ Instance of 'Product' แปลว่ายังไม่ได้ override หรือสะกด toString ผิด