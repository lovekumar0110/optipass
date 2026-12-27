int f0(int p0, int p1) {
  int v0 = p1;
  int v1 = p0;
  int v2 = (((11 - 20) + (7 * 5)) * p1);
  if (v2 > 1) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (0 + (v0 - (2 - p1)));
}
int f1(int p0, int p1) {
  int v0 = (((8 * 11) * p0) - (14 + p0));
  int v1 = (((4 - 1) - 2) * (p1 * 13));
  int v2 = (((v0 + 12) * (v0 - v0)) + 18);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if ((p1 * ((v1 * p1) * v2)) > 2) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0(((15 + 13) + ((7 * v0) - p1)), (p1 - (7 * (2 - p0))));
  return (4 + (12 * p1));
}
int main() {
  int acc = 0;
  acc = acc + f0(9, 4);
  acc = acc + f1(5, 4);
  print(acc);
  return 0;
}
