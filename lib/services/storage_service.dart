import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyUsername = 'username';
  static const String _keyCart = 'cart_items';
  static const String _keyProfileImagePath = 'profile_image';

  static const String _keyRegisteredUsers = 'registered_users';

  // Auth & User Management 
  Future<void> registerUser(Map<String, dynamic> userJson) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersList = prefs.getStringList(_keyRegisteredUsers) ?? [];
    
    // Convert current list of JSON strings to Map to check if username exists
    // Simplification
    usersList.add(json.encode(userJson));
    await prefs.setStringList(_keyRegisteredUsers, usersList);
  }

  Future<Map<String, dynamic>?> authenticateUser(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersList = prefs.getStringList(_keyRegisteredUsers) ?? [];
    
    for (String userStr in usersList) {
      final Map<String, dynamic> userJson = json.decode(userStr);
      if (userJson['username'] == username && userJson['password'] == password) {
        return userJson;
      }
    }
    return null; // Not found or wrong password
  }

  Future<Map<String, dynamic>?> getRegisteredUser(String username) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersList = prefs.getStringList(_keyRegisteredUsers) ?? [];
    
    for (String userStr in usersList) {
      final Map<String, dynamic> userJson = json.decode(userStr);
      if (userJson['username'] == username) {
        return userJson;
      }
    }
    return null;
  }

  // Session
  Future<void> saveLogin(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, username);
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUsername);
  }

  Future<String> _getScopedKey(String baseKey) async {
    final username = await getUsername() ?? 'default';
    return '${baseKey}_$username';
  }

  // Cart
  Future<List<int>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getScopedKey(_keyCart);
    final String? cartStr = prefs.getString(key);
    if (cartStr != null) {
      final List<dynamic> decoded = json.decode(cartStr);
      return decoded.map((e) => e as int).toList();
    }
    return [];
  }

  Future<void> addToCart(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getScopedKey(_keyCart);
    List<int> cartItems = await getCartItems();
    if (!cartItems.contains(productId)) {
      cartItems.add(productId);
      await prefs.setString(key, json.encode(cartItems));
    }
  }

  Future<void> removeFromCart(int productId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getScopedKey(_keyCart);
    List<int> cartItems = await getCartItems();
    cartItems.remove(productId);
    await prefs.setString(key, json.encode(cartItems));
  }

  Future<bool> isInCart(int productId) async {
    List<int> cartItems = await getCartItems();
    return cartItems.contains(productId);
  }

  // Profile Image
  Future<void> saveProfileImagePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getScopedKey(_keyProfileImagePath);
    await prefs.setString(key, path);
  }

  Future<String?> getProfileImagePath() async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _getScopedKey(_keyProfileImagePath);
    return prefs.getString(key);
  }
}
