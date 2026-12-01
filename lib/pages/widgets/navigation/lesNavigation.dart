import 'package:flutter/material.dart';
import 'bottom_nav_navigation.dart';
import 'tabbar_navigation.dart';

// Page de présentation des widgets de navigation Material
class LesNavigation extends StatelessWidget {
  const LesNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Navigation & Onglets',
            style: TextStyle(fontSize: 30, color: Colors.green),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Scaffold, AppBar, BottomNavigationBar, TabBar et TabBarView '
            'structurent la navigation principale d\'une application Material.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          BottomNavNavigation(),
          TabBarNavigation(),
        ],
      ),
    );
  }
}
