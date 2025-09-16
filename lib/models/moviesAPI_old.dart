class MoviesAPI{
  final int id;
  final String titre;
  final String description;
  final String image;

MoviesAPI ({
  required this.id,
  required this.titre,
  required this.description,
  required this.image,

});

factory MoviesAPI.fromJson(Map<String, dynamic> json) {
  return MoviesAPI(
  id: json['id'] ?? 0, 
  titre: json['titre'] ?? '', 
  description: json['description'] ?? '', 
  image: json['image'] ?? '');
}

Map<String, dynamic> tableJson(){
    return {
      'id': id,
      'titre': titre,
      'description': description,
      'image': image,
    };
  }
}
