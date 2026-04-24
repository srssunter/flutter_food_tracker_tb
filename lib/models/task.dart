//ไฟล์ที่ใช้แมปกับข้อมูลในตาราง บน Supabase
// ignore_for_file: non_constant_identifier_names

import 'dart:ffi';

class Task {
  //ตัวแปรที่ล้อกับชื่อคอลัมน์ในตาราง
  String? id;
  DateTime? fooddate;
  String? foodMeal;
  String? foodname;
  Float? foodPrice;
  int? foodPerson;
  String? foodImageUrl;


  //Constructor ที่เอาไว้แพ็กข้อมูลเวลาส่งไปเ Insert หรือ Update ไปยัง Supabase
  // ที่เอาไว้แพ็กข้อมูลเวลาส่งค่าระหว่างหน้าจอ หรือส่งค่าข้อมูลไปมาใดๆ
  Task({
    this.id,
    this.fooddate,
    this.foodMeal,
    this.foodname,
    this.foodPrice,
    this.foodPerson,
    this.foodImageUrl,
  });



  //คำสั่งในการแปลงข้อมูลจาก Supabase (เป็นJSON) มาใช้ในแอป fromJson
    factory Task.fromJson(Map<String, dynamic> json) => Task(
          id: json['id'],
          fooddate: json['fooddate'],
          foodMeal: json['foodMeal'],
          foodname: json['foodname'],
          foodPrice: json['foodPrice'],
          foodPerson: json['foodPerson'],
          foodImageUrl: json['foodImageUrl'],
        );


  //คำสั่งในการแปลงข้อมูลจากแอป ไปเป็น JSON เพื่อส่งไปยัง Supabase --> toJson
  Map<String, dynamic> toJson() => {
        'id': id,
        'fooddate': fooddate,
        'foodMeal': foodMeal,
        'foodname': foodname,
        'foodPrice': foodPrice,
        'foodPerson': foodPerson,
        'foodImageUrl': foodImageUrl,
      };
}