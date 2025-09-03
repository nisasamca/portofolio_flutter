import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial', // biar ga error Roboto di Flutter Web
      ),
      home: HomePage(),
    )); // end runApp

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 153, 153, 1),
      body: SafeArea(
        child: Center(
          
          child: Card(
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: const Color.fromRGBO(255, 204, 204, 1),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text(
                    "Nisa Samrotul Fuadah",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ), // end Text
                  const SizedBox(height: 10), // end SizedBox
                  const Text(
                    "Vocational Highschool Student\nat SMK Wikrama Bogor",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ), // end Text
                  const SizedBox(height: 30), // end SizedBox

                  // 🔘 Tombol pindah ke SecondPage
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SecondPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 20),
                    ),
                    child: const Text(
                      "Go to Next Page",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ), // end ElevatedButton
                ],
              ), // end Column
            ), // end Padding
          ), // end Card
        ), // end Center
      ), // end SafeArea
    ); // end Scaffold
  } // end build
} // end HomePage

class SecondPage extends StatelessWidget {
  const SecondPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE4),
      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.brown[200]!, // pakai ! biar non-null
        elevation: 0,
      ), // end AppBar
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 60, // besar lingkaran
                backgroundColor: Colors.brown[200],
                child: const CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage("image/portofolio.jpg"),
                  // ganti "assets/profile.jpg" dengan path foto lu
                ),
              ),
            ),
            const SizedBox(height: 20),
            // 🔶 About Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              color: Colors.amber[200],
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "About",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ), // end Text
                    SizedBox(height: 8), // end SizedBox
                    Text(
                      "saya adalah front end developer dan ui ux designer",
                      style: TextStyle(fontSize: 14),
                    ), // end Text
                  ],
                ), // end Column
              ), // end Padding
            ), // end Card

            // ⚪ History Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "History",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ), // end Text
                    SizedBox(height: 8), // end SizedBox
                    Text(
                      "2023 - Sekarang\nSMK Wikrama Bogor",
                      style: TextStyle(fontSize: 14),
                    ), // end Text
                    SizedBox(height: 8), // end SizedBox
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
                      style: TextStyle(fontSize: 14),
                    ), // end Text
                  ],
                ), // end Column
              ), // end Padding
            ), // end Card

            // 🔶 Skill Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              color: Colors.amber[200],
              elevation: 4,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Skill",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ), // end Text
                    SizedBox(height: 8), // end SizedBox
                    Text("HTML", style: TextStyle(fontSize: 14)),
                    Text("CSS", style: TextStyle(fontSize: 14)),
                    Text("Javascript", style: TextStyle(fontSize: 14)),
                    Text("Figma", style: TextStyle(fontSize: 14)),
                    Text("Flutter", style: TextStyle(fontSize: 14)),
                  ],
                ), // end Column
              ), // end Padding
            ), // end Card
          ],
        ), // end Column
      ), // end SingleChildScrollView
    ); // end Scaffold
  } // end build
} // end SecondPage
