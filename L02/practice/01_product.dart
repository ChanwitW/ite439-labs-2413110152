import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../L01/week01.dart';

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

  String shippingLabel(){
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  //getter method
  bool get isInstock => stock > 0;

  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

} // end of class product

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
  String toString() => 'ส่งฟรีทุกกรณี';

}//end of class book 

void main(){
  //กำหนด object เพื่อเรียกใช้ class product 
  final mouse = Product(id: 'p1', name: 'VGN Dragonfly F1 V5', price: 590);
  final labtop = Product(id: 'p2', name: 'Lenovo', price: 45990, stock: 5);

  //แสดงผลข้อมูลประจำ object
  print(mouse.name);
  print(labtop.name);
  print(labtop.price);
  print(labtop.stock);
  print('------------------------------------------------------------------------------');
  
  //เรียกใช้ method to sring 
  print(mouse); //Same as print(mouse.toString())
  print(labtop.shippingLabel());

  //เรียกใช้ getter method 
  print(mouse.isInstock);
  print(labtop.priceWithVat);

  //กำหนด object ของ class book
  final book = Book(id: 'B1', name: 'Call of Cthulhu', price: 350, author: 'HP.Lovecraft');

  print(book.isInstock);

  final cart = <Product>[mouse, labtop, book];
  for(final item in cart){
    print('${item.name} -> ${item.shippingLabel()}');
  }
}//end of method