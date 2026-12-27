int f0(int p0) {
  int v0 = (((p0 + p0) - (p0 - p0)) - p0);
  if ((((p0 - p0) * (11 * p0)) - ((0 - v0) * (p0 + v0))) > 7) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (p0 - ((v0 - v0) + (p0 * 5)));
}
int f1() {
  int v0 = 20;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  return (((0 - v0) * v0) * (v0 * (v0 * v0)));
}
int f2() {
  int v0 = (((6 + 11) + 17) - 19);
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  int c = f1();
  return c;
}
int main() {
  int acc = 0;
  acc = acc + f0(5);
  acc = acc + f1();
  acc = acc + f2();
  print(acc);
  return 0;
}
