import 'package:flutter/material.dart';
import 'model/Uniqulo.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Recipe Calculator'), centerTitle: true),
        body: SafeArea(
          child: Container(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return Card(
                  child: Column( // Column widget to display image and title vertically
                    children: [
                      Image.asset(Uniqulo.samples[index].imageUrl),
                      Text(Uniqulo.samples[index].title),
                    ],
                  ), // Column
                ); // Card
              },
              itemCount: Uniqulo.samples.length, // 3
            ), // ListView.builder
          ), // Container
        ), // SafeArea
      ), // Scaffold
    ); // MaterialApp
  }
}
