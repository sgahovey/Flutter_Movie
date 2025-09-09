import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

//   @override
//  Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.purpleAccent, 
//       body: Center(child: Text("FUCK THA SHI NIGGA".toUpperCase(),
//       style: TextStyle(
//         color: Colors.white, 
//         fontSize: 25, 
//         fontFamily: "Starbim"),
//       )
//       )
//     );
//   }
// }


//   @override
//  Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.purpleAccent, 
//       body: Container(
//         width: 500,
//         height: 500,
//         color: Colors.redAccent,
//         child: Text("1"),
//       )
      
//     );
//   }
// }

//   @override
//  Widget build(BuildContext context) {
//     return Scaffold(
//      appBar: AppBar(
//         title: const Text("SG F L I X"),
//         leading: IconButton( 
//           icon: const Icon(Icons.menu),
//           onPressed: (){
//             print("Menu cliqué");
//           },
//         ),
//         actions: [
//           IconButton(
//             onPressed: () {
//               print("Recherche");
//             }, 
//             icon: const Icon(Icons.search))
//         ],
//       ),
      
//     );
//   }
// }

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: Center( // pour centrer ton container
//       child: Container(
//         width: 200,
//         height: 200,
//         decoration: BoxDecoration(
//           color: Colors.cyan,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: Colors.black,
//             width: 3,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: const Color.fromARGB(255, 171, 28, 28).withOpacity(0.5),
//               blurRadius: 10,
//               offset: Offset(4, 4),
//             ),
//           ],
//         ),
//         child : Image.asset(
//           'assets/images/mario.webp',
//           width: 200,
//           height: 200,
//           fit: BoxFit.cover,
//         )
//       ),
//     ),
//   );
// }
// }

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: Stack( // ← il manquait "body:"
//       children: [
//         Container(
//           width: 200,
//           height: 200,
//           color: Colors.blue,
//         ),
//         Positioned(
//           top: 20,
//           left: 20,
//           child: Container(
//             width: 100,
//             height: 100,
//             color: Colors.red,
//           ),
//         ),
//       ],
//     ),
//   );
// }
// }

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: Row( // ← il manquait "body:"
//       children: [
//         Expanded(
//           flex: 1,
//           child: Container(
//             color: Colors.deepPurple, 
//             height: 1000,
//         ),
//     ),
//       Expanded(flex: 2,
//       child: Container(
//         color: Colors.pink, 
//         height: 1000,),
//           ),
//       ],
//     ),
// );
// }}

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: ListView(
//       children: [ // ← il manquait "body:"
//      ListTile(title: Text("Elément 1")),
//      ListTile(title: Text("Elément 1")),
//      ListTile(title: Text("Elément 1")),
//      ListTile(title: Text("Elément 1")),
//      ],
//     ),
//      );
// }
}