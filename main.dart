import 'package:flutter/material.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
      ),
      home: const MyHomePage(title: 'เลือกเมนูอาหาร'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // รายการเมนูอาหารทั้งหมด 22 เมนู
  List<foodMenu> menu = [
    foodMenu("กะเพราไก่", "60"),
    foodMenu("กะเพราหมูสับ", "60"),
    foodMenu("กะเพราหมูกรอบ", "75"),
    foodMenu("กะเพราทะเล", "80"),
    foodMenu("กะเพราเนื้อ", "85"),
    foodMenu("ข้าวผัดหมู", "60"),
    foodMenu("ข้าวผัดกุ้ง", "75"),
    foodMenu("ข้าวผัดปู", "90"),
    foodMenu("ข้าวไข่เจียวหมูสับ", "55"),
    foodMenu("ข้าวหมูกระเทียม", "65"),
    foodMenu("ข้าวคะน้าหมูกรอบ", "75"),
    foodMenu("ผัดซีอิ๊วหมู", "60"),
    foodMenu("ผัดไทยกุ้งสด", "80"),
    foodMenu("ราดหน้าทะเล", "85"),
    foodMenu("ต้มยำกุ้งน้ำข้น", "150"),
    foodMenu("ต้มแซ่บกระดูกอ่อน", "120"),
    foodMenu("แกงเขียวหวานไก่", "90"),
    foodMenu("แกงจืดเต้าหู้หมูสับ", "80"),
    foodMenu("ส้มตำไทย", "50"),
    foodMenu("ส้มตำปูปลาร้า", "50"),
    foodMenu("ลาบหมู", "75"),
    foodMenu("น้ำตกคอหมูย่าง", "90"),
  ];

  // ฟังก์ชันคำนวณราคารวมของทุกเมนูใน List
  int getTotalPrice() {
    int total = 0;
    for (var item in menu) {
      total += int.parse(item.price);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan, title: Text(widget.title)),
      body: ListView.builder(
        itemCount: menu.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "ร้านนี้ มี ${menu.length} เมนู , รวมราคาทุกเมนู เท่ากับ ${getTotalPrice()} บาท",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Color.fromARGB(255, 25, 109, 0),
                ),
              ),
            );
          }

          foodMenu food = menu[index - 1];
          return ListTile(
            title: Text(
              "เมนูที่ $index",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text("${food.name} ราคา ${food.price} บาท"),
          );
        },
      ),
    );
  }
}
