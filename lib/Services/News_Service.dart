import 'package:dio/dio.dart';
import 'package:newa_flutter/Models/News_Model.dart';

class NewsService {
  static Dio dio = Dio();

  static Future<NewsModel> getbusiness() async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines/?language=en&category=business&apiKey=6560270b4cd043d09f9e200f82e64afe",
      );
      return NewsModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<NewsModel> getsports() async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines/?language=en&category=sports&apiKey=6560270b4cd043d09f9e200f82e64afe",
      );
      return NewsModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<NewsModel> gettechnology() async {
    try {
      Response response = await dio.get(
        "https://newsapi.org/v2/top-headlines/?language=en&category=technology&apiKey=6560270b4cd043d09f9e200f82e64afe",
      );
      return NewsModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
