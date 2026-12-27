int f0() {
  int v0 = ((11 - (1 + 14)) * 11);
  int v1 = v0;
  if ((18 * 9) > 4) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (v1 * v1);
}
int f1(int p0, int p1) {
  int v0 = (3 * (p0 * p1));
  int v1 = 13;
  int v2 = (((p1 * p0) - (4 - p0)) + ((p0 * p0) + (p1 * p1)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  if ((p1 + (p1 * (v0 + 0))) > 9) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return 1;
}
int f2(int p0) {
  int v0 = 9;
  int v1 = (v0 - (p0 + 12));
  int c = f1(((v0 + (v0 + v1)) - v1), (v0 + v1));
  return (v1 - (v0 - 8));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(8, 5);
  acc = acc + f2(5);
  print(acc);
  return 0;
}
