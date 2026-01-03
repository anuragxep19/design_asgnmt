import 'dart:convert';
import 'package:design/model/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final String apiUrl = 'https://dummyjson.com/products';
  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final productList = jsonDecode(response.body);
      final List<ProductModel> products =
          (productList['products'] as List<dynamic>)
              .map((e) => ProductModel.fromJson(e))
              .toList();
      return products;
    } else {
      throw Exception('Failed to load products');
    }
  }
}
