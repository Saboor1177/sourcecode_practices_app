import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../home/model/cart_item.dart';

class MyCart extends StatelessWidget {
  final List<CartItem> cartItems;
  final Function(int) onRemove;
  final Function(int, bool) onUpdateQuantity;
  final VoidCallback onCheckout;

  const MyCart({
    super.key,
    required this.cartItems,
    required this.onRemove,
    required this.onUpdateQuantity,
    required this.onCheckout,
  });

  double get totalPrice => cartItems.fold(
    0,
    (sum, item) => sum + ((item.product.price ?? 0) * item.quantity),
  );

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // backgroundColor: Colors.grey[100],
      body: cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: size.width * 0.2,
                    color: Colors.grey[400],
                  ),
                  SizedBox(height: size.height * 0.02),
                  Text(
                    "Your Cart is Empty",
                    style: TextStyle(
                      fontSize: size.width * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(size.width * 0.03),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final cartItem = cartItems[index];
                      final product = cartItem.product;

                      return Container(
                        margin: EdgeInsets.only(bottom: size.height * 0.015),
                        padding: EdgeInsets.all(size.width * 0.03),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Product Image
                            Container(
                              width: size.width * 0.2,
                              height: size.width * 0.2,
                              padding: EdgeInsets.all(size.width * 0.02),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.network(
                                product.image ?? "",
                                fit: BoxFit.contain,
                              ),
                            ),
                            SizedBox(width: size.width * 0.03),
                            // Product Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.title ?? "",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: size.width * 0.04,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.005),
                                  Text(
                                    "\$${product.price}",
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: size.width * 0.038,
                                    ),
                                  ),
                                  SizedBox(height: size.height * 0.01),
                                  // Quantity Controls
                                  Row(
                                    children: [
                                      _buildQuantityBtn(
                                        size: size,
                                        icon: Icons.remove,
                                        onTap: () => onUpdateQuantity(
                                          product.id!,
                                          false,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: size.width * 0.03,
                                        ),
                                        child: Text(
                                          "${cartItem.quantity}",
                                          style: TextStyle(
                                            fontSize: size.width * 0.04,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      _buildQuantityBtn(
                                        size: size,
                                        icon: Icons.add,
                                        onTap: () =>
                                            onUpdateQuantity(product.id!, true),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Remove Button
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                                size: size.width * 0.06,
                              ),
                              onPressed: () => onRemove(product.id!),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                // Checkout Section
                Container(
                  padding: EdgeInsets.all(size.width * 0.05),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Amount",
                            style: TextStyle(
                                fontSize: size.width * 0.04,
                                color: Colors.grey),
                          ),
                          Text(
                            "\$${totalPrice.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: size.width * 0.055,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: size.height * 0.02),
                      SizedBox(
                        width: double.infinity,
                        height: size.height * 0.065,
                        child: ElevatedButton(
                          onPressed: () {
                            onCheckout();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Order Placed Successfully!"),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            "Proceed to Checkout",
                            style: TextStyle(
                              fontSize: size.width * 0.045,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildQuantityBtn({
    required Size size,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(size.width * 0.01),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Icon(
          icon,
          size: size.width * 0.045,
          color: Colors.black87,
        ),
      ),
    );
  }
}
