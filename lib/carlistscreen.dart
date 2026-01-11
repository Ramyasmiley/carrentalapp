import 'package:carrentalapp/cardetailsscreen.dart';
import 'package:carrentalapp/carmodel.dart';
import 'package:carrentalapp/loginscreen.dart';
import 'package:flutter/material.dart';

class CarListScreen extends StatelessWidget {
  final List<Car> cars = [
    Car("Swift", "Hatchback", 2000, true),
    Car("Creta", "SUV", 3000, true),
    Car("Innova", "MPV", 4000, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.teal[900],
          leading: GestureDetector(
            onTap: () {
              Navigator.push(
                  context,MaterialPageRoute(
                  builder: (_) => LoginScreen()
              )
              );

            },
            child: Icon(Icons.arrow_back),
          ),
          title: Text("Available Cars")),
      body: ListView.builder(
        itemCount: cars.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.directions_car,color: Colors.black,),
              title: Text(cars[index].name),
              subtitle: Text("₹${cars[index].price} / day",style: TextStyle(fontSize:18,color: Colors.black),),
              trailing: MaterialButton(color: Colors.teal,
                child: Text("View",style: TextStyle(fontSize:18,color: Colors.black ),),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CarDetailScreen(car: cars[index]),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}