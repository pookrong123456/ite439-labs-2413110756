Future<List<String>> fetchNames() async {
  await Future.delayed( const Duration(seconds: 2));
  return ['mouse', 'keyboard', 'laptop'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) {
      throw Exception('เครื่องข่ายขัดข้อง');
    }
    final items = await fetchNames();
    return 'โหลดสำเร็จ: ${items.length} รายการ';

  }catch(e){
    return 'โหลดไม่สำเร็จ: $e';
  }
}

void main() async{
  print ('เริ่มโหลด');

  final names = await fetchNames();
  print(names);
  print('โหลดเสร็จ');

 print(await safeFetch(shouldFail: false));
 print(await safeFetch(shouldFail: true));
}