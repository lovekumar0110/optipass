int f0() {
  int v0 = (((2 + 16) * 8) * (8 * 13));
  return 7;
}
int f1(int p0) {
  int v0 = p0;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v0 = v0 + k; }
  if ((((v0 - p0) - (15 * 8)) * 14) > 10) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((p0 + p0) - (0 * v0)) + ((p0 * p0) * (4 + p0)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(7);
  print(acc);
  return 0;
}
