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
  // List ข้อมูลเมนูอาหารตามสไลด์หน้า 17 - 18
  List<foodMenu> menu = [
    foodMenu("กุ้งเผา", "500"),
    foodMenu("กระเพราหมู", "80"),
    foodMenu("ข้าวผัด", "60"),
    foodMenu("ก๋วยเตี๋ยว", "70"),
    foodMenu("ใข่เจียว", "90"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.cyan, title: Text(widget.title)),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index) {
          foodMenu food = menu[index];
          return ListTile(
            leading: Icon(Icons.food_bank),
            title: Text(
              "เมนูที่ ${index + 1}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            subtitle: Text("${food.name} ราคา ${food.price} บาท"),
          );
        },
      ),
    );
  }
}
