class MovieModel {
  final int id;
  final String title;
  final String posterPath;
  final String backdropPath;
  final double voteAverage;

  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      posterPath: json['poster_path'] ?? '',
      backdropPath: json["backdrop_path"] ?? "",
      voteAverage: double.parse(json['vote_average'].toStringAsFixed(1)),
    );
  }
}
