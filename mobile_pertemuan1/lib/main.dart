import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First App',
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xffEAF2FF),

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff1565C0),
        title: Text(
          "My First App 🚀",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.account_circle,
              size: 110,
              color: Color(0xff1565C0),
            ),

            SizedBox(height: 30),

            Text(
              "Hello Bro 👋",
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: Color(0xff0D47A1),
              ),
            ),

            SizedBox(height: 15),

            Text(
              "Welcome to My App 🔥",
              style: TextStyle(
                fontSize: 22,
                color: Colors.black54,
              ),
            ),

            SizedBox(height: 50),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xff1565C0),
                padding: EdgeInsets.symmetric(
                  horizontal: 70,
                  vertical: 18,
                ),
                shape: StadiumBorder(),
                elevation: 8,
              ),

              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Login clicked"),
                  ),
                );
              },

              child: Text(
                "Login 🔐",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}