import 'package:carrentalapp/carlistscreen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Car Rental App 🚗 ",
                style: TextStyle(
                    fontSize: 50,
                    color: Colors.teal,
                    fontWeight: FontWeight.w900)
            ),
            SizedBox(
              width: 20,
              height: 40,
            ),
            Container(
              height: 450,
            width: 600,
            child:Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.0),
    ),
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: SingleChildScrollView(
              child: Column(
                children: [

                  TextField(
                    cursorColor: Colors.teal,
              controller: userController,
                    style: TextStyle(color: Colors.teal[900],fontSize: 16),
              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  labelText: " Enter Username",
                  enabledBorder: OutlineInputBorder(borderSide:BorderSide(color: Colors.grey)
                  ),
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.teal,width: 2)),
                  prefixIcon: Icon(Icons.person)
              ),
            ),
            SizedBox(height: 15),

                  TextFormField(
              cursorColor: Colors.teal,
              controller: passController,
              obscureText: true,
              style: TextStyle(color: Colors.teal[900],fontSize: 16),
              decoration: InputDecoration(
                filled: true,
                  fillColor: Colors.white,
                  labelText: "Enter Password",
                enabledBorder: OutlineInputBorder(borderSide:BorderSide(color: Colors.grey)
              ),
              focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.teal,width: 2)),
              prefixIcon: Icon(Icons.lock),
                suffixIcon: Icon(Icons.remove_red_eye),
              ),
                  ),
            SizedBox(height: 25),
                  Container(
                    height: 60,
                  width:double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    gradient: LinearGradient(
                        colors: [Colors.blue,Colors.green])
                  ),

                    child: MaterialButton(
              child: Text("Login",style: TextStyle(color: Colors.black,fontSize: 17,fontWeight:FontWeight.w100),),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => CarListScreen()),
                );
              },
            )
                  ) ],
        ),
      ),
    )
    )
    )
    ]
    )
      )
    );
  }
}




