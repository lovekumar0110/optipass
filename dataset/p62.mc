int f0() {
  int v0 = (14 - (16 + 8));
  if (v0 > 5) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((10 * v0) * 10) - ((v0 * v0) + 18));
}
int f1(int p0, int p1) {
  int v0 = p0;
  int v1 = p1;
  int v2 = ((p1 - v1) - (p0 + (14 + 7)));
  if ((((v0 - v1) - (18 - 12)) + ((12 - 18) * p0)) > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return (c - v2);
}
int f2() {
  int v0 = (19 - 15);
  int v1 = (((12 - v0) + (13 * v0)) - ((7 * 11) + (v0 * v0)));
  if ((((v0 * 11) * v0) - 13) > 4) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0();
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(0, 5);
  acc = acc + f2();
  print(acc);
  return 0;
}
