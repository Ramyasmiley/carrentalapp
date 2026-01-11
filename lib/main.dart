import 'package:carrentalapp/loginscreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(CarRentalApp());
}

class CarRentalApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental App',
      home: LoginScreen(),
    );
  }
}
