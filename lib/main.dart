import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/product_screen.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Productscreen(),
    );
  }
}
