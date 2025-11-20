import 'package:news_app/services/source_response/source.dart'; 

class Article {
  Source? source; 
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage; 
  String? publishedAt;
  String? content;

  Article({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromMap(Map<String, dynamic> data) {
    return Article(
      source: data['source'] == null
          ? null
          : Source.fromMap(data['source'] as Map<String, dynamic>),
      author: data['author'] as String?,
      title: data['title'] as String?,
      description: data['description'] as String?,
      url: data['url'] as String?,
      urlToImage: data['urlToImage'] as String?,
      publishedAt: data['publishedAt'] as String?,
      content: data['content'] as String?,
    );
  }

  // toMap للاكتمال
  Map<String, dynamic> toMap() => {
        'source': source?.toMap(),
        'author': author,
        'title': title,
        'description': description,
        'url': url,
        'urlToImage': urlToImage,
        'publishedAt': publishedAt,
        'content': content,
      };
}