
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String _userEmailKey = 'user_email';

  static Future<void> saveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userEmailKey, email);
  }
  static Future<void> setHasVisitedSite(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasVisitedSite', value);
  }

  static Future<bool> getHasVisitedSite() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('hasVisitedSite') ?? false;
  }
  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userEmailKey);
  }

  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userEmailKey);
  }
}


class SharedPreferencesHelper {
  static const String _visitedSitesKey = 'visited_sites';

  // Get list of visited site IDs
  static Future<List<String>> getVisitedSites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_visitedSitesKey) ?? [];
  }

  // Add a site ID to visited sites
  static Future<void> addVisitedSite(String siteId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> visitedSites = await getVisitedSites();

    if (!visitedSites.contains(siteId)) {
      visitedSites.add(siteId);
      await prefs.setStringList(_visitedSitesKey, visitedSites);
    }
  }

  // Check if a site has been visited
  static Future<bool> hasVisitedSite(String siteId) async {
    final List<String> visitedSites = await getVisitedSites();
    return visitedSites.contains(siteId);
  }

  // Clear all visited sites (for testing/debugging)
  static Future<void> clearVisitedSites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_visitedSitesKey);
  }
}