
import 'package:dio/dio.dart';
import 'package:movie_app/features/movies/data/model/actor.dart';
import 'package:movie_app/features/movies/data/model/genre_model.dart';
import 'package:movie_app/features/movies/data/model/movie_model.dart';
import 'package:movie_app/features/movies/data/model/movie_model_detail.dart';

class MovieService {
  final Dio dio;

  MovieService({required this.dio});

  Future<List<MovieModel>> fetchMovies() async{
    final respone = await dio.get(
      '/movie/popular',
      queryParameters: {
        'language': 'en-US',
        'page': 1,
      }
    );
    
    final List result = respone.data['results'];
    return result.map((json) => MovieModel.fromJson(json)).toList();
  }

  Future<List<GenreModel>> fetchGenres() async{
    final respone = await dio.get(
      '/genre/movie/list',
      queryParameters: {
        'language': 'en-US',
      }
    );
    
    final List result = respone.data['genres'];
    return result.map((json) => GenreModel.fromJson(json)).toList();
  }

  Future<List<MovieModel>> fetchMoviesByGenre(int genreId) async{
    final respone = await dio.get(
      '/discover/movie',
      queryParameters: {
        'language': 'en-US',
        'page': 1,
        if(genreId != 0) 'with_genres': genreId,
      }
    );
    
    final List result = respone.data['results'];
    return result.map((json) => MovieModel.fromJson(json)).toList();
  }

  Future<MovieModelDetail> fetchMovie(int id) async{
    final response = await dio.get(
      '/movie/$id',
      queryParameters: {
        'language': 'en-US',
      }
    );
    
    return MovieModelDetail.fromJson(response.data);
  }

  Future<List<Actor>> fetchListActor(int id) async{
    final response = await dio.get(
      '/movie/$id/credits',
      queryParameters: {
        'language': 'en-US',
      }
    );

    final listActors = response.data['cast'] as List;
    
    return listActors.map((e) => Actor.fromJson(e)).toList();
  }
  
}