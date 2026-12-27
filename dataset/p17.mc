int f0(int p0) {
  int v0 = (17 * 7);
  int v1 = 8;
  return (((v1 + p0) + (v1 + p0)) * (v0 * (v0 * 0)));
}
int f1(int p0) {
  int v0 = (((p0 - p0) - p0) * (p0 + (17 * 8)));
  int v1 = ((v0 - 11) + (6 - 15));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  int c = f0((((p0 - 3) + 9) - (2 * (12 - p0))));
  return ((18 + (c * c)) + ((c + v1) + (c + 10)));
}
int f2(int p0, int p1) {
  int v0 = (((p0 - p1) * p0) + ((p0 - p0) * (p1 - p0)));
  if ((v0 * (p1 * 0)) > 7) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (12 + (p0 * v0));
}
int main() {
  int acc = 0;
  acc = acc + f0(9);
  acc = acc + f1(6);
  acc = acc + f2(6, 0);
  print(acc);
  return 0;
}
