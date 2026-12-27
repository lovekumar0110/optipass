int f0(int p0, int p1) {
  int v0 = (((1 * 14) * (14 * 12)) * (1 + (p1 * 18)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  return (((p0 + v0) - p0) - p0);
}
int f1(int p0, int p1) {
  int v0 = (7 * (p1 * p1));
  if (((2 - (p0 + 2)) * p0) > 8) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0(((v0 + (v0 + p0)) * (p1 - p1)), 14);
  return ((p0 * (v0 * v0)) * (c + 19));
}
int f2(int p0) {
  int v0 = (((15 + 19) * (p0 - 1)) - p0);
  int c = f0(p0, v0);
  return (3 - (11 * 10));
}
int main() {
  int acc = 0;
  acc = acc + f0(7, 8);
  acc = acc + f1(1, 8);
  acc = acc + f2(1);
  print(acc);
  return 0;
}
