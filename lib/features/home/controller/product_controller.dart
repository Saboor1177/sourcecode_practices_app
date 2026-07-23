import 'package:flutter/services.dart';

import '../model/product_model.dart';
import '../service/product_service.dart';

class ProductController {
    final  ProductService service = ProductService();

  //ProductService() object bana deya hai taka us class ka function use kary
  // ku ka uska adar fetchproduct funtion bana howa hai

  Future<List<ProductModel>> getProducts() async {
    return await service.fetchProducts();
    //service ka functionn ko calll krna ka lya  await service.fetchProducts
  }
}
