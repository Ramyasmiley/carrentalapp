import 'package:carrentalapp/carmodel.dart';
import 'package:flutter/material.dart';

class ConfirmationScreen extends StatelessWidget {
  final Car car;
  final String name, date, location;

  ConfirmationScreen(
      {required this.car,
        required this.name,
        required this.date,
        required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.teal[900],
          title: Text("Booking Confirmed")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("✅ Booking Successful!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            Text("Customer: $name",style: TextStyle(color: Colors.black,fontSize: 16),),
            SizedBox(height: 15,),
            Text("Car: ${car.name}",style: TextStyle(color: Colors.black,fontSize: 16),),
            SizedBox(height: 15,),
            Text("Dates: $date",style: TextStyle(color: Colors.black,fontSize: 16),),
            SizedBox(height: 15,),
            Text("Location: $location",style:TextStyle(color: Colors.black,fontSize: 16),),
            SizedBox(height: 15,),
            Text("Price: ₹${car.price} / day",style: TextStyle(color: Colors.black,fontSize: 16),),
          ],
        ),
      ),
    );
  }
}