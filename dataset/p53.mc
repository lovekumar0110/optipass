int f0() {
  int v0 = (((11 * 14) * 1) + (4 - (1 + 1)));
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v1 = v1 + k; }
  return (1 - v1);
}
int f1(int p0) {
  int v0 = ((p0 + (p0 + p0)) + ((p0 + p0) + (p0 * p0)));
  int v1 = (((p0 * v0) + p0) * 19);
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v1 = v1 + k; }
  if ((((p0 + p0) + v1) - ((v1 + 17) - v0)) > 9) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (((p0 + 11) + v0) + ((v0 + 20) - (v0 + v0)));
}
int f2(int p0, int p1) {
  int v0 = ((p1 * (p0 + p0)) * ((p0 - 0) * (p1 + p0)));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  if ((p0 * ((16 * 12) - p1)) > 7) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0();
  return (((c + v0) * (p1 + 10)) + v0);
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(6);
  acc = acc + f2(6, 1);
  print(acc);
  return 0;
}
