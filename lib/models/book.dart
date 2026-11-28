/// Model representing a book in the store.
class Book {
  final String id;
  final String title;
  final String genre;
  final double price;
  final String description;
  final DateTime postedAt;
  final String posterName;
  final String posterPhone;
  final String posterAvatar;
  final String cover;

  const Book({
    required this.id,
    required this.title,
    required this.genre,
    required this.price,
    required this.description,
    required this.postedAt,
    required this.posterName,
    required this.posterPhone,
    required this.posterAvatar,
    required this.cover,
  });
}
