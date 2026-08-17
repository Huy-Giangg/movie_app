import 'package:intl/intl.dart';
import 'package:movie_app/features/movies/data/model/genre_model.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';

class MovieModelDetail extends MovieModel {
  final String overview;
  final String originalLanguage;
  DateTime? releaseDate;
  List<GenreModel>? genres;

  MovieModelDetail({
    required super.id,
    required super.title,
    required super.posterPath,
    required this.overview,
    required super.voteAverage,
    required super.backdropPath,

    this.releaseDate,
    this.genres, 
    required this.originalLanguage,
  });

  factory MovieModelDetail.fromJson(Map<String, dynamic> json) {
    final movieModel = MovieModel.fromJson(json);
    final release = json['release_date'];
    final language = json['original_language'];
    final listgenres = json['genres'] as List;

    DateTime? releaseDateTime;
    if (release != null && release.toString().isNotEmpty) {
      try {
        releaseDateTime = DateTime.parse(release.toString());
      } catch (e) {
        releaseDateTime = null;
      }
    }

    return MovieModelDetail(
      id: movieModel.id,
      title: movieModel.title,
      posterPath: movieModel.posterPath,
      backdropPath: movieModel.backdropPath,
      overview: json['overview'] ?? '',
      voteAverage: movieModel.voteAverage,
      releaseDate: releaseDateTime,
      originalLanguage: language,

      genres: listgenres.map((e) => GenreModel.fromJson(e)).toList(),
    );
  }

  
}
