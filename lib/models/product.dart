class Product {
  final int id;
  final String name;
  final String description;
  final String? image; // Can be null
  final int? category; // Foreign key to Category
  final String? categoryName; // For display purposes
  final int quantity;
  final double price;
  final int sold;
  final bool best;
  final bool featured;
  final bool stockStatus;
  final List<dynamic> availableColors;
  final List<dynamic> availableSizes;
  final double averageRating;

  Product({
    required this.id,
    required this.name,
    required this.description,
    this.image,
    this.category,
    this.categoryName,
    required this.quantity,
    required this.price,
    required this.sold,
    required this.best,
    required this.featured,
    required this.stockStatus,
    required this.availableColors,
    required this.availableSizes,
    required this.averageRating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      image: json['image'],
      category: json['category'],
      categoryName: json['category_name'],
      quantity: json['quantity'],
      price: double.parse(json['price'].toString()),
      sold: json['sold'],
      best: json['best'],
      featured: json['featured'],
      stockStatus: json['stock_status'],
      availableColors: json['available_colors'] ?? [],
      availableSizes: json['available_sizes'] ?? [],
      averageRating: double.parse(json['average_rating']?.toString() ?? '0.0'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image': image,
      'category': category,
      'quantity': quantity,
      'price': price,
      'sold': sold,
      'best': best,
      'featured': featured,
      'stock_status': stockStatus,
      'available_colors': availableColors,
      'available_sizes': availableSizes,
    };
  }

  // Helper method to check if product is in stock
  bool get isInStock => stockStatus && quantity > 0;

  // Helper method to get stock status text
  String get stockStatusText {
    if (!stockStatus) return 'Out of Stock';
    if (quantity == 0) return 'Sold Out';
    if (quantity < 10) return 'Low Stock';
    return 'In Stock';
  }
}