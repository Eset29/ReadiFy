class ReadingProgress {
  final int userId;
  final int bookId;
  final int lastPage;
  final DateTime lastRead;

  ReadingProgress({
    required this.userId,
    required this.bookId,
    required this.lastPage,
    required this.lastRead,
  });

  factory ReadingProgress.fromJson(Map<String, dynamic> json) {
    return ReadingProgress(
      userId: json['user_id'] as int,
      bookId: json['book_id'] as int,
      lastPage: json['last_page'] as int,
      lastRead: DateTime.parse(json['last_read'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'book_id': bookId,
      'last_page': lastPage,
      'last_read': lastRead.toIso8601String(),
    };
  }
}
