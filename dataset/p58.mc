int f0() {
  int v0 = ((6 - (9 - 14)) * ((3 + 15) + (2 - 17)));
  return 4;
}
int f1(int p0) {
  int v0 = p0;
  return (p0 + (v0 * (v0 * 10)));
}
int f2(int p0, int p1) {
  int v0 = p1;
  int v1 = (((5 + p1) - (v0 - v0)) + p0);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  if (15 > 0) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (v0 - ((p0 + p1) * (v1 + p1)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(0);
  acc = acc + f2(0, 2);
  print(acc);
  return 0;
}
