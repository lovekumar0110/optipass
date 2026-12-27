int f0(int p0, int p1) {
  int v0 = (p1 + p0);
  int v1 = p1;
  int v2 = (v0 - 19);
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  if (3 > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (p0 - (p1 + 13));
}
int f1(int p0, int p1) {
  int v0 = (((11 - 18) * p1) * ((p0 + p0) * (17 - 11)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  if (19 > 0) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((v0 * 19) * 8) + v0);
}
int main() {
  int acc = 0;
  acc = acc + f0(8, 3);
  acc = acc + f1(0, 4);
  print(acc);
  return 0;
}
