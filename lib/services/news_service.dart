import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  Future<List<NewsModel>> getNews() async {
    final response = await http.get(
      Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&category=sports&apiKey=3be2b0114cf84ecfa790d35d23693cd6',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List articles = data['articles'];

      return articles
          .map((item) => NewsModel.fromJson(item))
          .toList();
    }

    throw Exception('Gagal mengambil data');
  }
}