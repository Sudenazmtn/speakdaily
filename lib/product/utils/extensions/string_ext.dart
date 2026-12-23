extension StringExt on String {
  String clip(int maxLength) =>
      length > maxLength ? substring(0, maxLength) : this;
}
