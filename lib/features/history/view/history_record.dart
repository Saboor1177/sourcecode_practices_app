import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../home/model/history_model.dart';

class HistoryRecord extends StatelessWidget {
  final List<HistoryModel> history;
  const HistoryRecord({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // backgroundColor: Colors.grey[50],
      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: size.width * 0.2,
                    color: Colors.grey,
                  ),
                  SizedBox(height: size.height * 0.02),
                  Text(
                    "No History Found",
                    style: TextStyle(
                      fontSize: size.width * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(size.width * 0.03),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final order = history[index];
                final dateStr =
                    "${order.date.day}/${order.date.month}/${order.date.year} ${order.date.hour}:${order.date.minute}";

                return Card(
                  color: Colors.white.withValues(alpha: 1.0),
                  margin: EdgeInsets.only(bottom: size.height * 0.02),
                  // elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ExpansionTile(
                    leading: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: size.width * 0.06,
                    ),
                    title: Text(
                      "Order #${history.length - index}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: size.width * 0.04,
                      ),
                    ),
                    subtitle: Text(
                      dateStr,
                      style: TextStyle(fontSize: size.width * 0.035),
                    ),
                    trailing: Text(
                      "\$${order.totalAmount.toStringAsFixed(2)}",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: size.width * 0.04,
                      ),
                    ),
                    children: [
                      ...order.items.map(
                        (item) => ListTile(
                          leading: Container(
                            width: size.width * 0.1,
                            height: size.width * 0.1,
                            decoration: BoxDecoration(
                              color: Colors.grey[50],
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Image.network(
                              item.product.image ?? "",
                              fit: BoxFit.contain,
                            ),
                          ),
                          title: Text(
                            item.product.title ?? "",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: size.width * 0.035),
                          ),
                          subtitle: Text(
                            "Qty: ${item.quantity}",
                            style: TextStyle(fontSize: size.width * 0.032),
                          ),
                          trailing: Text(
                            "\$${((item.product.price ?? 0) * item.quantity).toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: size.width * 0.035,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(size.width * 0.03),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "Status: ",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: size.width * 0.035,
                              ),
                            ),
                            Text(
                              "Delivered",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: size.width * 0.035,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
