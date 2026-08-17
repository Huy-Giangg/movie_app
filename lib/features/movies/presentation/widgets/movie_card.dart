import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/app_colors.dart';
import 'package:movie_app/core/network/dio_client.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';
import 'package:movie_app/features/movies/data/services/movie_service.dart';
import 'package:movie_app/features/movies/presentation/pages/movie_detail_page.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;
  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: AppColors.searchBackground,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                  width: 180,
                  height: 280,
                  fit: BoxFit.cover,
                ),
              ), 
            ],
          ),
          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: Text(
              movie.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),

          const SizedBox(height: 4),

          SizedBox(
            width: double.infinity,
            child: Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent[700],
                  minimumSize: const Size(120, 34),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onPressed: () async {
                  final movieDetail = await MovieService(dio: DioClient.dio).fetchMovie(movie.id);
                  final listActors = await MovieService(dio: DioClient.dio).fetchListActor(movie.id);

                  if (context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDetailPage(
                          movie: movie,
                          movieDetail: movieDetail,
                          listActors: listActors,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "View Details",
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
