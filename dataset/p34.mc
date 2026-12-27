int f0(int p0) {
  int v0 = p0;
  int v1 = (13 - p0);
  int v2 = p0;
  return v1;
}
int f1(int p0, int p1) {
  int v0 = (p0 * (p0 + (p0 * 17)));
  int v1 = (18 * ((p0 * p0) + (10 - 2)));
  int v2 = (((11 + p1) + v0) * v1);
  if ((((11 * 14) + v1) - v1) > 5) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0(20);
  return p0;
}
int f2() {
  int v0 = 8;
  int v1 = (((8 * 4) - (11 * 4)) + ((8 * 17) * (18 * 0)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1(4, 2);
  acc = acc + f2();
  print(acc);
  return 0;
}
