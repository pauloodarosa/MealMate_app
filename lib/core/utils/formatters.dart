class Formatters {
  Formatters._();

  static String currency(double value) {
    return '${value.toStringAsFixed(2).replaceAll('.', ',')} €';
  }

  static String quantity(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1).replaceAll('.', ',');
  }
}
