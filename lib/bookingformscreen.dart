import 'package:carrentalapp/carmodel.dart';
import 'package:carrentalapp/confirmationscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BookingFormScreen extends StatelessWidget {
  final Car car;
  BookingFormScreen({required this.car});

  final nameController = TextEditingController();
  final dateController = TextEditingController();
  final locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal[900],
          title: Text("Booking Form")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              cursorColor: Colors.teal,
              controller: nameController,
              style: TextStyle(color: Colors.teal[900],fontSize: 16),
              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Customer Name",
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide (color: Colors.grey)
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.teal,width: 2)),
              )

            ),

            SizedBox(height: 15),

            TextField(
              cursorColor: Colors.teal,
              controller: dateController,
              style: TextStyle(color: Colors.teal[900],fontSize: 16),
              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: "Booking Dates",
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide (color: Colors.grey)
                  ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal,width: 2)),
            ),
            ),
            SizedBox(height: 15),

            TextField(
              cursorColor: Colors.teal,
              controller: locationController,
              style: TextStyle(color: Colors.teal[900],fontSize: 16),
              decoration: InputDecoration(
                filled: true,
                  fillColor: Colors.white,
                  labelText: "Pickup Location",
                  enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.grey)
                  ),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.teal,width: 2)),
              ),
            ),
            SizedBox(height: 20),

            MaterialButton(color: Colors.teal,
              child: Text("Confirm Booking"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConfirmationScreen(
                      car: car,
                      name: nameController.text,
                      date: dateController.text,
                      location: locationController.text,
                    ),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}