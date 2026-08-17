import 'package:dio/dio.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      headers: {
        'Authorization': 'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4OWU5YTcwNjE5NzM5Y2IxMjUzOTYzZTQ0ZjIwOGFjMiIsIm5iZiI6MTc3NjczNTA3OC42MDksInN1YiI6IjY5ZTZkMzY2OWUzOWQ4NGJkNmQxOGZlNSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.NuCo355Td0kqRK9K9WuVGVru_5aHQHFLFJg0xnKl2X0',
        'accept': 'application/json',
      },
    ),
  );
}