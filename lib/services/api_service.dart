import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com/products';

  Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?limit=0'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List productsJson = data['products'];
        return productsJson.map((e) => Product.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  Future<List<Product>> getProductsByCategory(String categorySlug) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/category/$categorySlug'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List productsJson = data['products'];
        return productsJson.map((e) => Product.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching products by category: $e');
      return [];
    }
  }

  Future<Product?> getProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Product.fromJson(data);
      }
      return null;
    } catch (e) {
      print('Error fetching product by id: $e');
      return null;
    }
  }

  Future<List<String>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/category-list'));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((e) => e.toString()).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching categories: $e');
      return [];
    }
  }
}
