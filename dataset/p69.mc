int f0() {
  int v0 = (11 - ((17 - 14) - (16 - 17)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  if ((v0 + (16 + v0)) > 4) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return ((v0 + v0) - v0);
}
int f1(int p0, int p1) {
  int v0 = (((p0 * p1) * (p1 * 15)) + p1);
  int v1 = p1;
  if ((((v1 + v1) * (v0 - 0)) - 19) > 4) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0();
  return p0;
}
int f2(int p0) {
  int v0 = (17 - p0);
  int v1 = ((14 + (v0 + v0)) * (5 + (p0 * 8)));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v1 = v1 + k; }
  int c = f0();
  return (((c - v1) - (p0 * v0)) + (20 * (v1 - p0)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(6, 0);
  acc = acc + f2(2);
  print(acc);
  return 0;
}
