class BookModel {
  final String title;
  final String? thumbnail;
  final String? description;

  BookModel({
    required this.title,
    this.thumbnail,
    this.description,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final info = json['volumeInfo'];

    return BookModel(
      title: info['title'] ?? 'No Title',
      thumbnail: info['imageLinks']?['thumbnail'],
      description: info['description'] ?? 'No Description',
    );
  }
}