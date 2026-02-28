class ChangeCalculator {
  static const List<int> notes = [500, 100, 50, 20, 10, 5, 2, 1];

  static Map<int, int> calculate(int amount) {
    Map<int, int> result = {};
    int remaining = amount;

    for (var note in notes) {
      result[note] = remaining ~/ note;
      remaining %= note;
    }
    return result;
  }
}