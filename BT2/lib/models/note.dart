class Note {
  final int? id;
  final String title;
  final String content;
  final int categoryId;
  final String? categoryName; // Dùng để hiển thị tên danh mục (từ JOIN)

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.categoryId,
    this.categoryName,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      categoryId: map['categoryId'],
      categoryName: map['category_name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
      'categoryId': categoryId,
    };
  }
}