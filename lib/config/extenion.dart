extension StringExt on String {
  String halfOfString() {
    return substring(0, (length / 2).toInt());
  }
}
