import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String favKey = "favorites";

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(favKey) ?? [];
  }

  Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favs = prefs.getStringList(favKey) ?? [];

    if (favs.contains(id.toString())) {
      favs.remove(id.toString());
    } else {
      favs.add(id.toString());
    }

    await prefs.setStringList(favKey, favs);
  }
}