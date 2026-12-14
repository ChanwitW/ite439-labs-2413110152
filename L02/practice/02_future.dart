Future<List<String>> fetchName() async {

  await Future.delayed(const Duration(seconds: 2));
  return ['Mouse', 'Labtop', 'Keyboard'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try{
    if(shouldFail){ //if (shouldfail) == true
      throw Exception('เครื่องขัดข้อง');
    }
    final items = await fetchName();
    return 'โหลดสำเร็จ : ${items.length} รายการ';
  }catch(e){
    return 'โหลดไม่สำเร็จ : $e';
  }

}

void main() async {
  print('Loading...');
  final names = await fetchName();
  print(names);
  print('Loaded...');

  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}