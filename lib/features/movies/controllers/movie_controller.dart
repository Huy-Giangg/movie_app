import 'package:get/get.dart';
import 'package:movie_app/features/movies/data/model/genre_model.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';
import 'package:movie_app/features/movies/data/services/movie_service.dart';

class MovieController extends GetxController {
  final MovieService movieService;

  MovieController({required this.movieService});

  final RxList<MovieModel> movies = <MovieModel>[].obs;
  final RxList<MovieModel> moviestrailer = <MovieModel>[].obs;
  final RxList<GenreModel> genres = <GenreModel>[].obs;
  final RxInt selectedGenreId = 0.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadMovies();
    loadGenres();
    loadMoviesByGenre(selectedGenreId.value);
  }

  Future<void> loadMovies() async {
    isLoading.value = true;
    try {
      moviestrailer.assignAll(await movieService.fetchMovies());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadGenres() async {
    final loadedGenres = await movieService.fetchGenres();
    genres.assignAll(loadedGenres);
  }

  Future<void> loadMoviesByGenre(int genreId) async {
    selectedGenreId.value = genreId;
    isLoading.value = true;
    try {
      final result = await movieService.fetchMoviesByGenre(genreId);
      movies.assignAll(result);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetGenreFilter() async {
    selectedGenreId.value = 0;
    await loadMoviesByGenre(selectedGenreId.value);
  }
}