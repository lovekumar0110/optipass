int f0(int p0) {
  int v0 = 20;
  int v1 = (p0 * v0);
  int v2 = (v1 + v0);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v2 = v2 + k; }
  return 4;
}
int f1(int p0, int p1) {
  int v0 = (0 + ((p0 - p0) * (5 * p1)));
  int v1 = p0;
  int v2 = (p0 * (v0 - (v1 * v0)));
  if (((11 - (p0 * p1)) + ((11 * v2) - (v0 - p0))) > 3) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0((17 + p1));
  return (((v1 + 2) * (p1 * v0)) - (20 + (p1 + 18)));
}
int f2() {
  int v0 = ((11 + 13) - 19);
  int v1 = (((v0 - v0) - (v0 * 10)) + v0);
  int v2 = 11;
  return 8;
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  acc = acc + f1(4, 4);
  acc = acc + f2();
  print(acc);
  return 0;
}
