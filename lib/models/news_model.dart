class NewsModel {
  final String title;
  final String category;
  final String image;
  final String time;
  final String author;
  final String content;

  NewsModel({
    required this.title,
    required this.category,
    required this.image,
    required this.time,
    required this.author,
    required this.content,
  });

  factory NewsModel.fromMap(Map<String, dynamic> map) {
    return NewsModel(
      title: map['title'],
      category: map['category'],
      image: map['image'],
      time: map['time'],
      author: map['author'],
      content: map['content'],
    );
  }
}
