import 'package:flutter/material.dart';
import 'container_center_layouts.dart';
import 'row_column_stack_layouts.dart';

// Page de présentation des widgets de mise en page (Layout widgets)
class LesLayouts extends StatelessWidget {
  const LesLayouts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Layouts',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Les Layout widgets organisent et mettent en forme les widgets enfants : '
            'Container, Center, Row, Column et Stack.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          ContainerCenterLayouts(),
          RowColumnStackLayouts(),
        ],
      ),
    );
  }
}
