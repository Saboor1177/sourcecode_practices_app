import 'package:flutter/material.dart';
import 'package:practices_app/modules/controller/fav_controller.dart';
import 'package:practices_app/modules/controller/getx_home_controller.dart';

class GetXHomeScreen extends StatefulWidget {
  const GetXHomeScreen({super.key});

  @override
  State<GetXHomeScreen> createState() => _GetXHomeScreenState();
}

class _GetXHomeScreenState extends State<GetXHomeScreen> {
  final FavController favController = FavController();
  final CounterController counterController = CounterController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("State Management Tutorials")),
      body: Column(
        children: [
          Text(
            counterController.counter.toString(),
            style: const TextStyle(fontSize: 40),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: favController.fruits.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    onTap: () {
                      setState(() {
                        String fruit = favController.fruits[index];
                        if (favController.favFruits.contains(fruit)) {
                          favController.removeFromFavouvite(fruit);
                        } else {
                          favController.addToFavouvite(fruit);
                        }
                      });
                    },
                    title: Text(favController.fruits[index]),
                    trailing: Icon(
                      Icons.favorite,
                      color: favController.favFruits.contains(
                        favController.fruits[index],
                      )
                          ? Colors.red
                          : Colors.grey,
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
          setState(() {
            counterController.incrementCounter();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
