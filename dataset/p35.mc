int f0(int p0) {
  int v0 = ((18 + (8 * p0)) - p0);
  if (1 > 0) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return p0;
}
int f1(int p0) {
  int v0 = ((p0 * (p0 - p0)) + p0);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v0 = v0 + k; }
  if ((v0 + p0) > 7) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0(p0);
  return p0;
}
int f2() {
  int v0 = 3;
  int v1 = (v0 * ((v0 * v0) * v0));
  int v2 = ((v1 * (v0 - 2)) * (v1 + (14 + v1)));
  return 9;
}
int main() {
  int acc = 0;
  acc = acc + f0(1);
  acc = acc + f1(3);
  acc = acc + f2();
  print(acc);
  return 0;
}
