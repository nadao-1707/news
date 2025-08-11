import 'package:flutter/material.dart';
import 'package:news/models/category_model.dart';
import 'package:news/pages/home_page.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = "home_screen";
  HomeScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Home",
          style: TextStyle(
            color: Color(0xff171717),
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [Icon(Icons.search, color: Color(0xff171717))],
        actionsPadding: EdgeInsets.symmetric(horizontal: 24),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: HomePage(),
      )
    );
  }
}
