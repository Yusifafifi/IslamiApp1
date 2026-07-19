import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostResentProvider extends ChangeNotifier {
  List<dynamic> mostRecentList = [].toSet().toList();

  void readMostRecent() async {
    var sharedPrefs = await SharedPreferences.getInstance();
    List<String> mostRecentListString =
        sharedPrefs.getStringList('mostRecent') ?? [];
    mostRecentList = mostRecentListString
        .map((element) => int.parse(element))
        .toList();
    notifyListeners();
    // return mostRecentList .toSet().toList();
  }
}
