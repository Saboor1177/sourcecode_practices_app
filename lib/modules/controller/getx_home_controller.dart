import 'package:get/get.dart';

class CounterController extends GetxController{

 RxInt counter = 1.obs;

   void incrementCounter(){
    counter.value++;
    print("counter.value: ${counter.value}");
  }
}