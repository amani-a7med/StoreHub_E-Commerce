class CartItemModel {
  final int id;
  final String title;
  final double price;
  final String thumbnail;
  final int quantity;

  CartItemModel({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.quantity,
  });

  double get subtotal => price * quantity;

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'price': price,
        'thumbnail': thumbnail,
        'quantity': quantity,
      };

  factory CartItemModel.fromMap(Map<String, dynamic> map) => CartItemModel(
        id: map['id'] as int,
        title: map['title'] as String,
        price: (map['price'] as num).toDouble(),
        thumbnail: map['thumbnail'] as String? ?? '',
        quantity: map['quantity'] as int,
      );

  CartItemModel copyWith({int? quantity}) => CartItemModel(
        id: id,
        title: title,
        price: price,
        thumbnail: thumbnail,
        quantity: quantity ?? this.quantity,
      );
}
