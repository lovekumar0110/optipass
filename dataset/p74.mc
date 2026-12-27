int f0(int p0, int p1) {
  int v0 = 5;
  return p1;
}
int f1(int p0, int p1) {
  int v0 = (p0 * (14 + (p1 - 13)));
  int v1 = 5;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  if ((p0 - ((p1 * v1) - (7 + 1))) > 7) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v0;
}
int f2(int p0, int p1) {
  int v0 = 9;
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  if (v0 > 2) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 7;
}
int main() {
  int acc = 0;
  acc = acc + f0(5, 1);
  acc = acc + f1(1, 9);
  acc = acc + f2(7, 3);
  print(acc);
  return 0;
}
