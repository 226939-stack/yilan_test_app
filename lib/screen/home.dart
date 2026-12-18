import 'package:flutter/material.dart';
import 'package:test_app/components/block.dart';
import 'package:test_app/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.someBar,
  });

  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menu selected')),
              );
            }, // 点击左侧菜单图标时触发该函数
            icon: const Icon(Icons.menu),
          ), // IconButton
          backgroundColor: Colors.blue,
          title: const Text("Profile"),
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: onToggleTheme,
            ),
          ],
        ), // AppBar
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              ClipOval(
                child: Image.asset(
                  'assets/images/YiLan.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "PeiYiLan",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(88.888),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.school, size: 17, color: Colors.yellow),
                    SizedBox(width: 4),
                    Text(
                      "Student",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Block(
                      "some title",
                      "assets/images/cat.jpg",
                      colour: Colors.green,
                      number: 19,
                    ),
                    Block(
                      "bla bla bla",
                      "assets/images/cat.jpg",
                      colour: Colors.blue,
                    ),
                    Block(
                      "bla bla bla",
                      "assets/images/cat.jpg",
                      colour: Colors.red,
                    ),
                    Block(
                      "bla bla bla",
                      "assets/images/cat.jpg",
                      colour: Colors.yellow,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const MoodSelector(),
            ],
          ),
        ),
        bottomNavigationBar: someBar, // Column
      ), // Scaffold
    ); // MaterialApp
  }
}
