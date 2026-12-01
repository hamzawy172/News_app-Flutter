class NewsModel {
  String status;
  List<dynamic>? articles;

  NewsModel({required this.articles, required this.status});

  factory NewsModel.fromjson(Map<String, dynamic> json) {
    return NewsModel(articles: json["articles"], status: json["status"]);
  }
}
