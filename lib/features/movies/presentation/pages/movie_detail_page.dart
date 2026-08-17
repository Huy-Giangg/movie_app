import 'package:flutter/material.dart';

import 'package:movie_app/core/network/dio_client.dart';
import 'package:movie_app/features/movies/data/model/actor.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';
import 'package:movie_app/features/movies/data/model/movie_model_detail.dart';
import 'package:movie_app/features/movies/data/services/movie_service.dart';
import 'package:movie_app/features/movies/presentation/widgets/actor_chip.dart';
import 'package:movie_app/features/movies/presentation/widgets/genre_chip.dart';
import 'package:movie_app/features/movies/presentation/widgets/info_card.dart';

class MovieDetailPage extends StatefulWidget {
  final MovieModel movie;
  final MovieModelDetail movieDetail;
  final List<Actor> listActors;

  const MovieDetailPage({
    super.key,
    required this.movie,
    required this.movieDetail,
    required this.listActors,
  });

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  late MovieService _movieService;
  late Future<MovieModelDetail> _movieDetail;
  late Future<List<Actor>> _listActors;

  @override
  void initState() {
    super.initState();
    _movieService = MovieService(dio: DioClient.dio);
    _movieDetail = Future.value(widget.movieDetail);
    _listActors = Future.value(widget.listActors);
  }

  String getLanguageName(String code) {
    const languages = {
      'en': 'English',
      'vi': 'Vietnamese',
      'ko': 'Korean',
      'ja': 'Japanese',
      'zh': 'Chinese',
      'fr': 'French',
      'de': 'German',
      'es': 'Spanish',
      'it': 'Italian',
      'pt': 'Portuguese',
      'ru': 'Russian',
      'th': 'Thai',
      'id': 'Indonesian',
      'hi': 'Hindi',
      'ar': 'Arabic',
      'tr': 'Turkish',
      'nl': 'Dutch',
      'sv': 'Swedish',
      'pl': 'Polish',
      'uk': 'Ukrainian',
    };

    return languages[code] ?? 'Unknown';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: FutureBuilder<MovieModelDetail>(
        future: _movieDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Lỗi: ${snapshot.error}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          final movieDetail = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 400,
                  child: Image.network(
                    "https://image.tmdb.org/t/p/w500${movieDetail.backdropPath}",
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[800],
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16.0),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (movieDetail.genres != null &&
                          movieDetail.genres!.isNotEmpty)
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: movieDetail.genres!.map((genre) {
                            return GenreChip(label: genre.name);
                          }).toList(),
                        )
                      else
                        const Text(
                          'No genres',
                          style: TextStyle(color: Colors.white70),
                        ),

                      const SizedBox(height: 16.0),

                      Text(
                        movieDetail.title,
                        style: const TextStyle(
                          fontSize: 28.0,
                          color: Colors.yellowAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8.0),

                      Text(
                        movieDetail.overview,
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 16.0),

                      InfoCard(
                        title: "Release Date: ",
                        desc: movieDetail.releaseDate != null
                            ? movieDetail.releaseDate.toString().split(' ')[0]
                            : 'Unknown',
                      ),
                      const SizedBox(height: 8.0),
                      InfoCard(
                        title: "Vote Average: ",
                        desc: "${movieDetail.voteAverage}/10",
                      ),
                      const SizedBox(height: 8.0),
                      InfoCard(
                        title: "Language: ",
                        desc: getLanguageName(movieDetail.originalLanguage),
                      ),

                      const SizedBox(height: 16.0),

                      Text(
                        "Actors",
                        style: const TextStyle(
                          fontSize: 28.0,
                          color: Colors.yellowAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8.0),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: widget.listActors
                            .take(4)
                            .map(
                              (actor) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: SizedBox(
                                  width: 90,
                                  child: ActorChip(
                                    actorName: actor.name,
                                    actorImage: actor.profilePath,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),

                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     ActorChip(
                      //       actorName: "Bérénice Bejo",
                      //       actorImage: "act1.png",
                      //     ),
                      //     const SizedBox(width: 8.0),
                      //     ActorChip(
                      //       actorName: "Nassim Lyes",
                      //       actorImage: "act2.png",
                      //     ),
                      //     const SizedBox(width: 8.0),
                      //     ActorChip(
                      //       actorName: "Léa Léviant",
                      //       actorImage: "act3.png",
                      //     ),
                      //   ],
                      // ),

                      // Genres are rendered above in the Wrap widget.
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {},
          child: const Text(
            "Open IMDb",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow[700],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16.0),
          ),
        ),
      ),
    );
  }
}
