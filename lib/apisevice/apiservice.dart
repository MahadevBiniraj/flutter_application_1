import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class Apiservice {
  static const String baseUrl = "https://fakestoreapi.com";
  Future<List<ProductModel>> getproducts() async {
    final url = Uri.parse("$baseUrl/products");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      // var converteddata = jsonDecode(response.body);
      final productModel = productModelFromJson(response.body);
      print(response.body);
      return productModel;
    } else {
      throw Exception();
    }
  }
}
