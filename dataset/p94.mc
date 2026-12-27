int f0() {
  int v0 = (0 * ((13 * 8) * 0));
  if ((v0 - ((v0 + 9) - (v0 - v0))) > 0) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return ((1 - v0) + ((v0 - v0) * (v0 + v0)));
}
int f1() {
  int v0 = 18;
  return (v0 * (11 * (v0 * 20)));
}
int f2(int p0) {
  int v0 = (10 - ((p0 * p0) + (4 + p0)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v0 = v0 + k; }
  if ((p0 - p0) > 1) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((v0 * 20) - (v0 - p0)) * ((17 + v0) * (v0 - 14)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  acc = acc + f2(1);
  print(acc);
  return 0;
}
