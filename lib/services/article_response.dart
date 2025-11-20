import 'article.dart';

class ArticleResponse {
  String? status;
  String? code;
  String? message;
  int? totalResults;
  List<Article>? articles;

  ArticleResponse({
    this.status,
    this.code,
    this.message,
    this.totalResults,
    this.articles,
  });

  factory ArticleResponse.fromMap(Map<String, dynamic> data) {
    return ArticleResponse(
      status: data['status'] as String?,
      code: data['code'] as String?,
      message: data['message'] as String?,
      totalResults: data['totalResults'] as int?,
      articles: (data['articles'] as List<dynamic>?)
          ?.map((e) => Article.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() => {
        'status': status,
        'code': code,
        'message': message,
        'totalResults': totalResults,
        'articles': articles?.map((e) => e.toMap()).toList(),
      };
}
