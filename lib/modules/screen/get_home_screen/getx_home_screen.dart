import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practices_app/modules/controller/fav_controller.dart';
import 'package:practices_app/modules/controller/getx_home_controller.dart';

class GetXHomeScreen extends StatefulWidget {
  const GetXHomeScreen({super.key});

  @override
  State<GetXHomeScreen> createState() => _GetXHomeScreenState();
}

class _GetXHomeScreenState extends State<GetXHomeScreen> {
  final FavController favController = Get.put(FavController());
  final CounterController counterController = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(
      appBar: AppBar(title: const Text("GetX Tutorials")),
      body: Column(
        children: [

          Obx(() => Text(
                counterController.counter.toString(),
                style: const TextStyle(fontSize: 40),
              )),

          Expanded(
            child: ListView.builder(
              itemCount: favController.fruits.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    onTap: () {
                      String fruit = favController.fruits[index].toString();
                      if (favController.favFruits.contains(fruit)) {
                        favController.removeFromFavouvite(fruit);
                      } else {
                        favController.addToFavouvite(fruit);
                      }
                    },
                    title: Text(favController.fruits[index].toString()),
                    trailing: Obx(
                      () => Icon(
                        Icons.favorite,
                        color: favController.favFruits.contains(
                          favController.fruits[index].toString(),
                        )
                            ? Colors.red
                            : Colors.grey,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counterController.incrementCounter();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
