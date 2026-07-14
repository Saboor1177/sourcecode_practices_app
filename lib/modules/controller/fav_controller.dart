import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class FavController extends GetxController {

  List<String> fruits = ["orange", "apple", "banana"].obs;
  RxList favFruits = [].obs;

  addToFavouvite(String value){
    favFruits.add(value);
  }
  removeFromFavouvite(String value){
    favFruits.remove(value);
  }

}