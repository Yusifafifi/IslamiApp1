import 'package:shared_preferences/shared_preferences.dart';

/// write data  ///  save data
void saveLastSuraIndex(int lastSuraIndex) async {
  var sharedPrefs = await SharedPreferences.getInstance();
  List<String> mostRecentList = sharedPrefs.getStringList('mostRecent') ?? [];

  if (mostRecentList.contains('$lastSuraIndex')) {
    mostRecentList.remove('$lastSuraIndex');
    mostRecentList.insert(0, '$lastSuraIndex');
  } else {
    mostRecentList.insert(0, '$lastSuraIndex');
  }
  if (mostRecentList.length > 5) {
    mostRecentList.removeLast();
  }
  sharedPrefs.setStringList('mostRecent', mostRecentList);
}

/// read data
///
Future<List<int>> readMostRecent() async {
  var sharedPrefs = await SharedPreferences.getInstance();
  List<String> mostRecentListString =
      sharedPrefs.getStringList('mostRecent') ?? [];
  List<int> mostRecentInt = mostRecentListString
      .map((element) => int.parse(element))
      .toList();
  return mostRecentInt.toSet().toList();
}
