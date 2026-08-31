class WishlistItemModel {
  final int id;
  final String title;
  final double price;
  final String thumbnail;

  WishlistItemModel({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'price': price,
        'thumbnail': thumbnail,
      };

  factory WishlistItemModel.fromMap(Map<String, dynamic> map) =>
      WishlistItemModel(
        id: map['id'] as int,
        title: map['title'] as String,
        price: (map['price'] as num).toDouble(),
        thumbnail: map['thumbnail'] as String? ?? '',
      );
}
