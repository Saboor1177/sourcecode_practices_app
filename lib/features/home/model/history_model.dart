import 'cart_item.dart';

class HistoryModel {
  final List<CartItem> items;
  final double totalAmount;
  final DateTime date;

  HistoryModel({
    required this.items,
    required this.totalAmount,
    required this.date,
  });
}