/*String greet(String name , int age) {
  return 'Hi $name, age $age';
}*/

String greet({
  required String name , 
  int age = 18
})=> 'Hi $name, age $age';
void main () {
  //print(greet('Chanwit', 20));
  //print(greet('Keawsakul', 21));
  print(greet(age: 20 , name: 'Chanwit'));
}