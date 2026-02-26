class CalculatorService {
  static double average(List<double> numbers){
    if (numbers.isEmpty) return 0;
    double sum = numbers.reduce((a,b) => a + b);
    return sum / numbers.length;
  }
}