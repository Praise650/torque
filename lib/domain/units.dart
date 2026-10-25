import 'models/enums.dart';

const double kmPerMile = 1.609344;

double milesToKm(double miles) => miles * kmPerMile;
double kmToMiles(double km) => km / kmPerMile;
double fahrenheitToCelsius(double f) => (f - 32) * 5 / 9;
double celsiusToFahrenheit(double c) => c * 9 / 5 + 32;
double psiToKpa(double psi) => psi * 6.894757;
double kpaToPsi(double kpa) => kpa / 6.894757;

/// Storage is always miles / °F / psi; this converts at the UI edge.
class Units {
  const Units(this.system);

  final UnitSystem system;

  bool get isMetric => system == UnitSystem.metric;

  String get distanceUnit => isMetric ? 'km' : 'mi';
  String get temperatureUnit => isMetric ? '°C' : '°F';
  String get pressureUnit => isMetric ? 'kPa' : 'psi';

  /// Miles (storage) to display value, rounded to a whole number.
  int distance(num miles) => (isMetric ? milesToKm(miles.toDouble()) : miles).round();

  /// Display value (what the user typed) to miles for storage.
  int milesFromDisplay(num value) => (isMetric ? kmToMiles(value.toDouble()) : value).round();

  int temperature(num fahrenheit) =>
      (isMetric ? fahrenheitToCelsius(fahrenheit.toDouble()) : fahrenheit).round();

  int pressure(num psi) => (isMetric ? psiToKpa(psi.toDouble()) : psi).round();

  /// e.g. "41,200 mi" / "66,306 km".
  String formatDistance(num miles) => '${groupDigits(distance(miles))} $distanceUnit';

  String formatTemperature(num fahrenheit) => '${temperature(fahrenheit)}$temperatureUnit';

  static String groupDigits(int n) {
    final s = n.abs().toString();
    final b = StringBuffer(n < 0 ? '-' : '');
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return b.toString();
  }
}
