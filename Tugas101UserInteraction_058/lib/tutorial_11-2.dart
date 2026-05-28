import 'package:flutter/material.dart';

class MyApp11_2 extends StatefulWidget {
  @override
  _MyApp11_2State createState() => _MyApp11_2State();
}

class _MyApp11_2State extends State<MyApp11_2> {
  List<Map<String, dynamic>> data = [
    {"title": "Native App", "color": Colors.red},
    {"title": "Hybrid App", "color": Colors.grey},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(backgroundColor: data[index]['color']),
            title: Text(data[index]['title']),
            onTap: () => print("Detail untuk Muhammad Arsyad Zaidan"),
          ),
        );
      },
    );
  }
}
