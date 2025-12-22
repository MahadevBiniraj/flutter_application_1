import 'package:flutter/material.dart';
import 'package:flutter_application_1/apisevice/apiservice.dart';
import 'package:flutter_application_1/models/product_model.dart';

class ProductsController with ChangeNotifier {
  List<ProductModel> myproducts = [];
  final apiservice = Apiservice();
  bool isloading = false;
  String? error;
  void getproducts() async {
    print("product method called");
    isloading = true;
    error = null;
    notifyListeners();
    try {
      myproducts = await apiservice.getproducts();
    } catch (e) {
      error = e.toString();
    } finally {
      isloading = false;
    }
  }
}
