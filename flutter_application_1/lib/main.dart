import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IconDemo(),
    );
  }
}

class IconDemo extends StatelessWidget {
  void showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Icon Clicked!"),
        backgroundColor: const Color.fromARGB(255, 74, 50, 116),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Icon Demo"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 192, 11, 26),

        // Icon on right side
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () => showSnackBar(context),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(255, 12, 189, 178), Colors.purple.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Text(
          "Tap the icon in AppBar",
          style: TextStyle(
            fontSize: 18,
            color: const Color.fromARGB(255, 62, 176, 27),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}