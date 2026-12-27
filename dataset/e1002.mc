int f0(int p0, int p1) {
  int v0 = (p0 * (16 + 1));
  int v1 = (((5 - v0) * 16) * ((2 + p0) * v0));
  return p1;
}
int f1() {
  int v0 = 13;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v0 = v0 + k; }
  if ((v0 * (0 + (v0 * v0))) > 4) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 0;
}
int f2(int p0, int p1) {
  int v0 = p1;
  int v1 = ((1 + 2) - 20);
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0(6, 4);
  acc = acc + f1();
  acc = acc + f2(4, 4);
  print(acc);
  return 0;
}
