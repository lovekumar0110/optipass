int f0(int p0, int p1) {
  int v0 = ((20 * (3 - p1)) + ((2 * p0) * (p0 * p1)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  return (((19 * v0) * 3) - ((20 * 15) * (1 * 1)));
}
int main() {
  int acc = 0;
  acc = acc + f0(4, 7);
  print(acc);
  return 0;
}
