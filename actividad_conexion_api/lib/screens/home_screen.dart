import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Pantalla Inicial"),
      ),

      body: Center(
        child: Image.network(
          "https://picsum.photos/400",
          width: 300,
        ),
      ),

    );

  }
}