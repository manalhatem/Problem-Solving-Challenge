class DifferenceOfSquares {
  int squareOfSum(int number) {
    final sum = number * (number + 1) ~/ 2;
    return sum * sum;
  }

  int sumOfSquares(int number) {
    return number * (number + 1) * (2 * number + 1) ~/ 6;
  }

  int differenceOfSquares(int number) {
    return squareOfSum(number) - sumOfSquares(number);
  }
}