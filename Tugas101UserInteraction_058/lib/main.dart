import 'package:flutter/material.dart';
import 'package:Tugas101UserInteraction_058/tutorial_11-1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 10.1 - Muhammad Arsyad Zaidan',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Tugas 10.1 - Arsyad Zaidan'),
      debugShowCheckedModeBanner: false,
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
  final data = const [
    {"tgl": "02/03/2022", "nilai": "150"},
    {"tgl": "01/02/2022", "nilai": "140"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Column(
          children: [
            Text("Selamat Datang, Muhammad Arsyad Zaidan"),
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text("Tanggal: ${data[index]['tgl']}"),
                  subtitle: Text("Nilai: ${data[index]['nilai']}"),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyApp11_1()),
              ),
              child: const Text('Go to Tutorial 11-1'),
            ),
          ],
        ),
      ),
    );
  }
}
