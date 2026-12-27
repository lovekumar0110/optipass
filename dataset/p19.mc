int f0() {
  int v0 = 6;
  int v1 = 9;
  int v2 = ((v1 + (0 * 2)) + v0);
  if (12 > 7) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (5 * (v2 + (v0 + 3)));
}
int f1(int p0, int p1) {
  int v0 = (((p1 * p1) * (7 + p1)) - 8);
  int v1 = (((p0 - p1) * (p1 * 13)) + ((p0 + p1) + p1));
  int v2 = ((p0 - (0 - 9)) * ((v0 + v0) + p1));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v2 = v2 + k; }
  return v2;
}
int f2(int p0) {
  int v0 = (((16 - 18) - (7 + p0)) * (12 * p0));
  int v1 = (20 * ((11 + v0) - (v0 - p0)));
  int v2 = 5;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  return (((v0 * p0) - p0) * (9 * (p0 * v0)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(5, 7);
  acc = acc + f2(8);
  print(acc);
  return 0;
}
