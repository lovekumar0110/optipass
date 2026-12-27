int f0(int p0, int p1) {
  int v0 = ((p0 + (6 + p0)) * (12 - p1));
  int v1 = (((p0 + 11) * (p1 * v0)) - p1);
  int v2 = (2 * 20);
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  if ((((v1 + p0) - (6 * v1)) * p0) > 2) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (6 - ((v0 + 12) + v0));
}
int f1(int p0, int p1) {
  int v0 = 9;
  int v1 = (((16 - 14) + (p1 + p1)) + p0);
  int v2 = (v1 * (15 - (p0 - 17)));
  if ((((v1 * v0) * (10 * v0)) - p0) > 0) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return p0;
}
int f2() {
  int v0 = (9 - 13);
  int v1 = 16;
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  return (6 + 1);
}
int main() {
  int acc = 0;
  acc = acc + f0(0, 4);
  acc = acc + f1(3, 6);
  acc = acc + f2();
  print(acc);
  return 0;
}
