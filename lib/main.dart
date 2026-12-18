import 'package:flutter/material.dart';
import 'package:test_app/components/block.dart';
import 'package:test_app/screen/home.dart';
import 'package:test_app/screen/settings.dart';

// 程序的入口
void main() {
  runApp(const Towa());
}

class Towa extends StatefulWidget {
  const Towa({super.key});

  @override
  State<Towa> createState() => _TowaState();
}

class _TowaState extends State<Towa> {
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  // keeping track of the index (function using)
  void _onNavigationItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // private widget for the BottemNavigationeBar
  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavigationItemTapped,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
        BottomNavigationBarItem(icon: Icon(Icons.star), label: 'star'),
      ],
    ); // BottomNavigationBar
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: _selectedIndex == 0
          ? HomePage(
              isDarkMode: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              someBar: _buildBottomNavigationBar(), // 注意这里参数名要和你 home.dart 里一致
            )
          : SettingsScreen(
              bottomNavigationBar: _buildBottomNavigationBar(), // 👈 传进去
            ), // Scaffold
    ); // MaterialApp
  }
}
