import 'package:flutter/material.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

 @override
Widget build(BuildContext context) {
  List<String> items = List.generate(50, (i) => 'Item $i');

  return Scaffold(
    appBar: AppBar(
      title: Text('Chapter 6'),
      backgroundColor: const Color.fromARGB(255, 108, 65, 218),
    ),
    body: GridView.builder(
      padding: EdgeInsets.all(8.0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 8.0,
        crossAxisSpacing: 8.0,
        crossAxisCount: 3,
        childAspectRatio: 0.9,
      ),
      itemCount: items.length,
      itemBuilder: (BuildContext context, int idx) {
        return Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.red[(100 * ((idx % 6) + 1))]!,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Text(items[idx]),
        );
      },
    ),
  );
}
}