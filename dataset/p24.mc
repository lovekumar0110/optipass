int f0(int p0) {
  int v0 = 6;
  int v1 = 4;
  int v2 = (0 - ((0 * v0) * (15 + 8)));
  if (v1 > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return ((2 - 4) - (6 + (20 + v0)));
}
int f1(int p0, int p1) {
  int v0 = (p0 * (p1 * (p0 - p1)));
  int v1 = p0;
  int v2 = ((11 + v0) - ((v0 * v1) * (v1 + v0)));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v2 = v2 + k; }
  int c = f0(((12 * v1) - (0 - (p0 + 4))));
  return ((p1 + p1) + ((v0 - p1) + p0));
}
int f2(int p0, int p1) {
  int v0 = ((14 - (p0 - p0)) + 9);
  int v1 = (((p0 - 20) * (8 - p0)) - ((p1 - 4) + (p0 * 0)));
  int v2 = p1;
  if (v0 > 0) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f1((v2 - v1), (((v1 + p1) * 9) * ((v0 + 19) + 20)));
  return (((11 + v1) - (v2 + p0)) + 7);
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1(7, 7);
  acc = acc + f2(2, 8);
  print(acc);
  return 0;
}
