class FavController {
  List<String> fruits = ["orange", "apple", "banana"];
  List<String> favFruits = [];

  void addToFavouvite(String value) {
    favFruits.add(value);
  }

  void removeFromFavouvite(String value) {
    favFruits.remove(value);
  }
}
