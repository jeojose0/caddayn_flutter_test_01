class Product {
  final int id;
  final String name;
  final double price;
  final String category;
  final String emoji;
  final String description;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.emoji,
    required this.description,
    required this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['title'],
      price: (json['price'] as num).toDouble(),
      category: json['category'] ?? 'General',
      emoji: _getCategoryEmoji(json['category']),
      description: json['description'] ?? 'No description available',
      image: json['image'] ?? '',
    );
  }

  static String _getCategoryEmoji(String? category) {
    if (category == null) return '📦';

    final cat = category.toLowerCase();
    if (cat.contains('electronic')) return '💻';
    if (cat.contains('jewelry') || cat.contains('jewelery')) return '💎';
    if (cat.contains('men') || cat.contains('clothing')) return '👔';
    if (cat.contains('women')) return '👗';
    return '📦';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name,
      'price': price,
      'category': category,
      'emoji': emoji,
      'description': description,
      'image': image,
    };
  }
}
