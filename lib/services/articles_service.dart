import 'package:dio/dio.dart';
import 'package:news_app/models/article_model.dart';

class ArticlesService {
  static Dio dio = Dio();
  static Future<Articles> fetchData({required String category}) async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=b9c50983e9c34f40ad4b9da3b2d3d54c",
      );
      return Articles.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception("Other error: ${other.toString()}");
    }
  }

  static Future<Articles> searchBytitle({required String title}) async {
    Response response = await dio.get(
      "https://newsapi.org/v2/everything?q=$title&from=2026-11-01&sortBy=publishedAt&apiKey=b9c50983e9c34f40ad4b9da3b2d3d54c",
    );
    return Articles.fromJson(response.data);
  }
}
