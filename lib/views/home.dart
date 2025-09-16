import 'package:flutter/material.dart';
import '../widgets/movieCart.dart';
import '../services/api_service.dart';  
import '../models/moviesAPI.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 120,
        title: const Text(
          "MOVIES",
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              
              children: const [
                Text("TOUS",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent)),
                Text("WESTERN",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent)),
                Text("HORREUR",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent)),
                Text("COMEDIE",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent)),
              ],
            ),
          ),

          Container(
            
            child: Stack(

              children: [
 Image.asset(
              'assets/images/mario.webp',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
            ),
            const Positioned(
              top:170,
              right:10,
        child: Icon(Icons.play_circle, size: 32, color: Colors.white),
            )
              ],
            )
          ),

         Expanded(
  child: FutureBuilder<List<MoviesAPI>>(
    future: Apiservice.fetchPopularMovies(),
    builder: (context, snap) {
      if (snap.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.deepPurpleAccent),
        );
      }
      if (snap.hasError) {
        return const Center(
          child: Text('Erreur réseau', style: TextStyle(color: Colors.white)),
        );
      }

      final movies = snap.data ?? [];
      if (movies.isEmpty) {
        return const Center(
          child: Text('Aucun film', style: TextStyle(color: Colors.white70)),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        itemCount: movies.length,
        separatorBuilder: (_, __) =>
            const Divider(color: Colors.grey, indent: 12, endIndent: 12),
        itemBuilder: (_, i) {
          final m = movies[i];
          return MovieCart(
            // MovieCart utilise Image.asset => on met une image locale en placeholder
            image: 'assets/images/mario.webp', // TODO: mets un vrai placeholder si tu veux
            titre: m.titre,
            description: m.description.isEmpty ? '—' : m.description,
          );
        },
      );
    },
  ),
),

        ],
      ),

  bottomNavigationBar: BottomNavigationBar(
    backgroundColor: Colors.white,
    selectedItemColor: Colors.deepPurpleAccent,
    unselectedItemColor: Colors.deepPurpleAccent,
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.movie_creation_outlined),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: '',
      ),
    ],
  ),
    );
  }
}
