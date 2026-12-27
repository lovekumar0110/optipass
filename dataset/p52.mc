int f0() {
  int v0 = ((1 + 13) + ((0 + 17) - (7 + 5)));
  int v1 = v0;
  int v2 = ((v1 + (11 * v1)) * ((v1 + 13) * (v0 + v1)));
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  return (6 - v0);
}
int f1(int p0, int p1) {
  int v0 = ((7 * (7 * 12)) * (4 + (11 - p0)));
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v0 = v0 + k; }
  if ((0 + 5) > 8) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0();
  return 7;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(5, 3);
  print(acc);
  return 0;
}
