int f0() {
  int v0 = (((4 * 6) - (7 * 14)) + 15);
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v0 = v0 + k; }
  return ((v0 * v0) * (v0 * v0));
}
int f1(int p0, int p1) {
  int v0 = (17 - ((p0 + p1) * p0));
  int v1 = p1;
  if (p0 > 7) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0();
  return (((p0 + 12) + p0) + ((v1 * p0) - (v0 - v1)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(4, 3);
  print(acc);
  return 0;
}
