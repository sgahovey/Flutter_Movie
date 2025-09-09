import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

    @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("MOVIES",
       style: TextStyle(
          fontSize: 60,
          fontWeight: FontWeight.bold,
          color: Colors.white 
        ),
      ),
      centerTitle: true,
      backgroundColor: Colors.deepPurpleAccent,
            ),
    body: Column(
      children: [

        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Text("TOUS", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("WESTERN", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("HORREUR", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("COMEDIE", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),

        Container(
          child: Image.asset(
            'assets/images/mario.webp',
            width: 500,
            height: 200,
          fit: BoxFit.cover,
          ),
        ),
      ],
    ),
  );
}
}
