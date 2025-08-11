extension StringExtension on String{
  String getFirstLetters() {
    if (isEmpty) {
      return this;
    } else if (length < 2) {
      return this[0].toUpperCase();
    } else {
      return split(' ')
          .map((element) => element[0].toUpperCase())
          .toList()
          .join('');
    }
  }
}