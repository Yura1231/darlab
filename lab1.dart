import 'dart:math';

void main() {
  double x = 1.23;
  double y = 4.6;
  double z = 33.6;

  Function ft = outer(x, y, z);

  for (int i = 0; i < 10; i++) {
    ft();
  }
}

Function outer(double x, double y, double z) {
  
  double b(double x, double y, double z) {
    return pow(cos(atan(pow(x, 2) + (y / z) + 1)), 2) +
        (x / y) * exp(3 * x + y);
  }


  return () {
    double a = (1 +
            sqrt(
              pow(sin(pow((x + y).abs(), 0.4)), 2) / 2 +
              pow(b(x, y, z), 2) + 
              pow(sin(pow(y, 3)), 2),
            )) +
        tan(3 * x / y);

    print("x=$x y=$y z=$z a=$a");
    x++;
  };
}
