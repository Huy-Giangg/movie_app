import 'package:flutter/material.dart';

class ActorChip extends StatelessWidget {
  final String actorName;
  final String actorImage;
  const ActorChip({
    super.key,
    required this.actorName,
    required this.actorImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: Image.network(
            "https://image.tmdb.org/t/p/w200${actorImage}",
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 80,
                height: 80,
                color: Colors.grey[800],
                child: const Icon(Icons.person, color: Colors.white),
              );
            },
          ),
        ),

        const SizedBox(height: 4.0),

        Text(actorName, style: TextStyle(color: Colors.white, fontSize: 14.0)),
      ],
    );
  }
}
