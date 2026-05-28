import 'package:flutter/material.dart';
import 'package:Tugas101UserInteraction_058/tutorial_11-2.dart';

class MyApp11_1 extends StatelessWidget {
  const MyApp11_1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage11_1(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage11_1 extends StatefulWidget {
  const MyHomePage11_1({Key? key}) : super(key: key);

  @override
  _MyHomePage11_1State createState() => _MyHomePage11_1State();
}

class _MyHomePage11_1State extends State<MyHomePage11_1> {
  int selected = 0;
  PageController pc = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pc,
        onPageChanged: (i) => setState(() => selected = i),
        children: [
          Center(child: Text("Home - Arsyad Zaidan")),
          MyApp11_2(), // Memanggil Tutorial 11-2
          Center(child: Text("Profile - Arsyad Zaidan")),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selected,
        onTap: (i) {
          setState(() => selected = i);
          pc.jumpToPage(i);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.email), label: 'Email'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
