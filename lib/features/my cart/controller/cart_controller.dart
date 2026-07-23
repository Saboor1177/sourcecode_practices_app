import '../../home/model/cart_item.dart';
import '../../home/model/history_model.dart';
import '../../home/model/product_model.dart';

class CartController {
  static final CartController _instance = CartController._internal();
  factory CartController() => _instance;
  CartController._internal();

  final Map<int, CartItem> _cartItems = {};
  final List<HistoryModel> _historyItems = [];

  Map<int, CartItem> get cartItems => _cartItems;
  List<HistoryModel> get historyItems => _historyItems;

  void addToCart(ProductModel product) {
    if (product.id == null) return;

    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id]!.quantity++;
    } else {
      _cartItems[product.id!] = CartItem(product: product);
    }
  }

  void incrementQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems[productId]!.quantity++;
    }
  }

  void decrementQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]!.quantity > 1) {
        _cartItems[productId]!.quantity--;
      } else {
        _cartItems.remove(productId);
      }
    }
  }

  void removeItem(int productId) {
    _cartItems.remove(productId);
  }

  void checkout() {
    if (_cartItems.isEmpty) return;

    _historyItems.insert(
      0,
      HistoryModel(
        items: _cartItems.values.toList(),
        totalAmount: totalPrice,
        date: DateTime.now(),
      ),
    );

    _cartItems.clear();
  }

  double get totalPrice => _cartItems.values.fold(
    0,
    (sum, item) => sum + ((item.product.price ?? 0) * item.quantity),
  );

  int get totalItems =>
      _cartItems.values.fold(0, (sum, item) => sum + item.quantity);
}
