import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;
  String? selectedColor;
  String? selectedSize;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedColor,
    this.selectedSize,
  });

  double get totalPrice => product.price * quantity;

  CartItem copyWith({
    int? quantity,
    String? selectedColor,
    String? selectedSize,
  }) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
    );
  }
}

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    return _items.fold(0, (sum, item) {
      return sum + item.totalPrice;
    });
  }

  int get totalItems {
    return _items.fold(0, (sum, item) {
      return sum + item.quantity;
    });
  }

  void addToCart(Product product, {String? color, String? size}) {
    final index = _items.indexWhere((item) => 
        item.product.id == product.id &&
        item.selectedColor == color &&
        item.selectedSize == size);

    if (index >= 0) {
      // If same product with same color/size exists, increase quantity
      _items[index] = _items[index].copyWith(
        quantity: _items[index].quantity + 1,
      );
    } else {
      // Add new item to cart
      _items.add(CartItem(
        product: product,
        quantity: 1,
        selectedColor: color,
        selectedSize: size,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(int productId, {String? color, String? size}) {
    _items.removeWhere((item) => 
        item.product.id == productId &&
        item.selectedColor == color &&
        item.selectedSize == size);
    notifyListeners();
  }

  void removeItem(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void increaseQuantity(CartItem item) {
    final index = _items.indexOf(item);
    if (index >= 0) {
      _items[index] = item.copyWith(quantity: item.quantity + 1);
      notifyListeners();
    }
  }

  void decreaseQuantity(CartItem item) {
    final index = _items.indexOf(item);
    if (index >= 0) {
      if (item.quantity > 1) {
        _items[index] = item.copyWith(quantity: item.quantity - 1);
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void updateItemVariation(CartItem item, {String? color, String? size}) {
    final index = _items.indexOf(item);
    if (index >= 0) {
      _items[index] = item.copyWith(
        selectedColor: color,
        selectedSize: size,
      );
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isProductInCart(Product product, {String? color, String? size}) {
    return _items.any((item) => 
        item.product.id == product.id &&
        item.selectedColor == color &&
        item.selectedSize == size);
  }

  int getProductQuantityInCart(Product product, {String? color, String? size}) {
    final item = _items.firstWhere((item) => 
        item.product.id == product.id &&
        item.selectedColor == color &&
        item.selectedSize == size,
      orElse: () => CartItem(product: product, quantity: 0),
    );
    return item.quantity;
  }
}