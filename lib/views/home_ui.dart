// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_app/views/about_ui.dart';
import 'package:flutter_body_health_calculator_app/views/bmi_ui.dart';
import 'package:flutter_body_health_calculator_app/views/bmr_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  int? selectedIndex = 1;

  List<Widget> subPages = [
    BmiUi(),
    BmrUi(),
    AboutUi(),
  ];


@override
  Widget build(BuildContext context) {
      return Scaffold(
      // แสดง AppBar
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      // แสดง BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex!,
        selectedItemColor: const Color.fromARGB(255, 231, 102, 210),
        unselectedItemColor: const Color.fromARGB(255, 239, 204, 240),
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'BMI',
          ), // BottomNavigationBarItem
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'About',
          ), // BottomNavigationBarItem
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.heartCircleCheck),
            label: 'BMR',
          ), // BottomNavigationBarItem
        ],
      ), // BottomNavigationBar
    ); // Scaffold
  }
}
