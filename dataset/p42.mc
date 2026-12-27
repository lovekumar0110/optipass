int f0() {
  int v0 = (4 * 17);
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  if (v0 > 8) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 17;
}
int f1(int p0) {
  int v0 = (5 * (p0 + p0));
  return ((v0 * p0) - ((12 - v0) + v0));
}
int f2(int p0, int p1) {
  int v0 = ((5 - 20) * ((1 + 10) - p1));
  int v1 = v0;
  int v2 = (v0 * ((p1 + p0) + (p1 * p0)));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  return ((17 - (v0 - p0)) * (p1 * (9 * p1)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(2);
  acc = acc + f2(5, 2);
  print(acc);
  return 0;
}
