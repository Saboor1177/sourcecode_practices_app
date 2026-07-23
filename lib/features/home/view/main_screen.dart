import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_colors.dart';
import 'package:practices_app/core/widgets/custom_text.dart';
import 'package:practices_app/features/my%20cart/views/my_cart.dart';
import 'package:practices_app/features/profile/views/profile_screen.dart';
import '../../../core/widgets/custom_bottom_nav.dart';
import '../../history/view/history_record.dart';
import '../../my cart/controller/cart_controller.dart';
import '../model/cart_item.dart';
import '../model/history_model.dart';
import '../model/product_model.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<CartItem> _cartItems = [];
  final List<HistoryModel> _history = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _addItemToCart(ProductModel product) {
    setState(() {
      bool found = false;
      for (var item in _cartItems) {
        if (item.product.id == product.id) {
          item.quantity++;
          found = true;
          break;
        }
      }
      if (!found) {
        _cartItems.add(CartItem(product: product));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product.title} added to cart"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _removeItemFromCart(int productId) {
    setState(() {
      _cartItems.removeWhere((item) => item.product.id == productId);
    });
  }

  void _updateQuantity(int productId, bool increment) {
    setState(() {
      for (var item in _cartItems) {
        if (item.product.id == productId) {
          if (increment) {
            item.quantity++;
          } else if (item.quantity > 1) {
            item.quantity--;
          }
          break;
        }
      }
    });
  }

  void _checkout() {
    if (_cartItems.isEmpty) return;
    setState(() {
      double total = _cartItems.fold(
        0,
        (sum, item) => sum + ((item.product.price ?? 0) * item.quantity),
      );
      _history.insert(
        0,
        HistoryModel(
          items: List.from(_cartItems),
          totalAmount: total,
          date: DateTime.now(),
        ),
      );
      _cartItems.clear();
    });
  }

  int get _totalCartCount =>
      _cartItems.fold(0, (sum, item) => sum + item.quantity);

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeScreen(
          onAddToCart: _addItemToCart),
      MyCart(
        cartItems: _cartItems,
        onRemove: _removeItemFromCart,
        onUpdateQuantity: _updateQuantity,
        onCheckout: _checkout,
      ),
      HistoryRecord(
          history: _history),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.primary,
        title: const CustomText1(text: "SABOOR STORE"),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                },
                icon: const Icon(
                  Icons.shopping_cart,
                  color: AppColors.textWhite,
                ),
              ),
              if (_totalCartCount > 0)
                Positioned(
                  right: 1,
                  top: -1,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '$_totalCartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _selectedIndex,
        cartCount: _totalCartCount,
        onTap: _onItemTapped,
      ),
    );
  }
}
