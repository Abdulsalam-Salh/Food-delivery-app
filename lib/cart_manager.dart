import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartManager {
  // القائمة ستبدأ فارغة وتتحمل بياناتها من الذاكرة لاحقاً
  static List<Map<String, dynamic>> cartItems = [];

  static const String _storageKey = 'my_cart_key';
  static SharedPreferences? _prefs;

  // 1. دالة تهيئة وقراءة البيانات عند تشغيل التطبيق لأول مرة
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    final String? cachedData = _prefs!.getString(_storageKey);

    if (cachedData != null) {
      final List<dynamic> decodedList = jsonDecode(cachedData);
      cartItems = decodedList
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
  }

  // 2. دالة الحفظ التي سنستدعيها عند تعديل أي عنصر (زيادة، نقصان، حذف)
  static Future<void> save() async {
    _prefs ??= await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(cartItems);
    await _prefs!.setString(_storageKey, encodedData);
  }

  // دالة الإضافة
  static void addToCart({
    required String name,
    required String image,
    required double price,
    required int qty,
  }) {
    int index = cartItems.indexWhere((item) => item["name"] == name);

    if (index != -1) {
      cartItems[index]["qty"] += qty;
    } else {
      cartItems.add({"name": name, "image": image, "price": price, "qty": qty});
    }
    save(); // حفظ السلة فوراً في ذاكرة الجهاز
  }

  // CartManager لإدارة التفاعلات 
  static Set<String> favoriteItems = {};
  static void toggleFavorite(String name) => favoriteItems.contains(name)
      ? favoriteItems.remove(name)
      : favoriteItems.add(name);
}
