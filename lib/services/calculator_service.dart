class CalculatorService {
  static double calculateArea(List<double> numbers){
    if (numbers.isEmpty) return 0;
    double area = numbers.reduce((a,b) => a * b);
    return area;
  }
}