import 'package:carrentalapp/bookingformscreen.dart';
import 'package:carrentalapp/carmodel.dart';
import 'package:flutter/material.dart';

class CarDetailScreen extends StatelessWidget {
  final Car car;
  CarDetailScreen({required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal[900],
          leading: GestureDetector(onTap: () {
            Navigator.pop(context);
          },
            child: Icon(Icons.arrow_back),
          ),
          title: Text(car.name)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Car Type: ${car.type}", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Price: ₹${car.price} per day",
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text(
              "Availability: ${car.available ? "Available" : "Not Available"}",
              style: TextStyle(
                fontSize: 18,
                color: car.available ? Colors.green : Colors.red,
              ),
            ),
            SizedBox(height: 30),

            MaterialButton(color: Colors.teal,
              child: Text("Book Now"),
              onPressed: car.available
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingFormScreen(car: car),
                  ),
                );
              }
                  : null,
            )
          ],
        ),
      ),
    );
  }
}
