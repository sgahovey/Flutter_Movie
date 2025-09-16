class MoviesAPI {
  final int id;
  final String titre;        // TMDb: title
  final String description;  // TMDb: overview
  final String image;        // URL complète du poster

  const MoviesAPI({
    required this.id,
    required this.titre,
    required this.description,
    required this.image,
  });

  factory MoviesAPI.fromJson(Map<String, dynamic> json) {
    final String? posterPath = json['poster_path'];
    final String posterUrl = (posterPath == null || posterPath.isEmpty)
        ? '' // pas d’image
        : 'https://image.tmdb.org/t/p/w500$posterPath';

    return MoviesAPI(
      id: json['id'] ?? 0,
      titre: (json['title'] ?? '').toString(),
      description: (json['overview'] ?? '').toString(),
      image: posterUrl, // ← URL dynamique construite ici
    );
  }
}
