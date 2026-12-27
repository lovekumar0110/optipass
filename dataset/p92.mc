int f0(int p0, int p1) {
  int v0 = ((3 * (p0 * 10)) + p0);
  int v1 = (13 - ((4 - p1) - 5));
  int v2 = p1;
  if ((9 - ((v2 * v1) + (10 * v1))) > 7) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 4;
}
int f1(int p0) {
  int v0 = (((p0 + 0) + 19) - ((5 * p0) + (p0 * p0)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  int c = f0((((19 - 5) * (20 - p0)) * (v0 - 6)), ((p0 + (5 - p0)) + (17 + (17 * 10))));
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0(9, 3);
  acc = acc + f1(5);
  print(acc);
  return 0;
}
