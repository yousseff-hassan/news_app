// api_manager.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// تأكد إن المسارات دي صح في مشروعك
import 'package:news_app/services/source_response/source_response.dart';
import 'package:news_app/services/article_response.dart';

class ApiManager {
  static const String _baseUrl = 'newsapi.org';
  static const String _apiKey = '5a974d7207f147dca48d7c2f2b8504eb';

  // 🟢 1. جلب المصادر (Sources)
  static Future<SourceResponse> getSources(String category) async {
    try {
      final url = Uri.https(_baseUrl, '/v2/sources', {
        'apiKey': _apiKey,
        'category': category.toLowerCase(),
      });

      final response = await http.get(url);
      final json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return SourceResponse.fromMap(json);
      } else {
        debugPrint('API Error (getSources): ${response.statusCode} ${response.body}');
        throw Exception('Failed to fetch sources: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('API Connection Error (getSources): $e');
      throw Exception('Failed to connect to API: $e');
    }
  }

  // 🟢 2. جلب الأخبار (Articles)
  static Future<ArticleResponse> getArticles(String sourceId) async {
    try {
      final url = Uri.https(_baseUrl, '/v2/everything', {
        'apiKey': _apiKey,
        'sources': sourceId,
      });

      final response = await http.get(url);
      final json = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return ArticleResponse.fromMap(json);
      } else {
        debugPrint('API Error (getArticles): ${response.statusCode} ${response.body}');
        throw Exception('Failed to fetch articles: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('API Connection Error (getArticles): $e');
      throw Exception('Failed to connect to API: $e');
    }
  }
}
