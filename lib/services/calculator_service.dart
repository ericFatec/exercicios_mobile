class CalculatorService {
  static double discount(double value, double discount_percent){
    if (discount_percent == 0) return value;
    return value * (1-discount_percent/100);
  }
}