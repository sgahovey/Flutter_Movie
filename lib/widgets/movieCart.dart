import 'package:flutter/material.dart';

class MovieCart extends StatelessWidget {
  final String image;
  final String titre;
  final String description;

  const MovieCart({
    super.key,
    required this.image,
    required this.titre,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Image.asset(
                image,
                width: 110,
                height: 80,
                fit: BoxFit.cover,
              ),
              const Positioned(
                right: 5,
                bottom: 5,
                child: Icon(Icons.play_circle, size: 20, color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titre,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(color: Colors.grey),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
