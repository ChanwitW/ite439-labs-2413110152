void main() {
  final score = [82, 91, 75, 68];
  final price = [120, 45, 300];
  final nums = [3, 8, 12, 5];

  final passes = score.where((s)=> s >= 80).toList();
  print(passes);

  final sale = price.map((p) => p*0.9).toList();
  print(sale);

  final total = nums.reduce((a,b) => a+b);
  print(total);

  //หาค่ามากสุดของตัวแปร nums(list) โดยใช้ reduce function
  final maxV = nums.reduce((a,b) => a>b ? a:b);
  print(maxV);

  //กำหนดตัวแปรคือ total_score ให้หาผลรวมของคะแนนทั้งหมด
  final total_score = score.reduce((a,b)=> a+b);
  print(total_score); 

  //หาค่าเฉลี่ยของคะแนนทั้งหมดและแสดงทาง console
  print((total_score / score.length).toStringAsFixed(2));
}