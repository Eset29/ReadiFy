class Book {
  final int id;
  final String title;
  final String author;
  final String category;
  final String coverImage;
  final String filePath;
  final String description;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.coverImage,
    required this.filePath,
    required this.description,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as int,
      title: json['title'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      coverImage: json['cover_image'] as String,
      filePath: json['file_path'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'cover_image': coverImage,
      'file_path': filePath,
      'description': description,
    };
  }
}
