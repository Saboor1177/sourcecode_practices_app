import 'dart:convert';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;

import '../constants/api_url.dart';
import '../model/product_model.dart';



class ProductService {

  Future<List<ProductModel>> fetchProducts() async { // method hota hai ya fetchProducts
    final response = await http.get(  // HTTP.GET USE FOR INFORM SERVER TO GET DATA
      Uri.parse(ApiUrl.products),
    );

    debugPrint("response: $response");
    debugPrint("Uri.parse: ${Uri.parse}");
    debugPrint("response.statusCode: ${response.statusCode}");
    debugPrint("response.body: ${response.body}");


    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);  // USE DIRECT CALL JSON

      debugPrint("data: $data");

      return data.map((e){
        return ProductModel.fromJson(e);
      }).toList();
    } else {
      throw Exception("API Failed");
    }
  }
}


