int f0(int p0) {
  int v0 = 3;
  int v1 = 4;
  return p0;
}
int f1(int p0, int p1) {
  int v0 = p0;
  int v1 = 7;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  int c = f0(3);
  return ((14 - (v1 * 11)) * 1);
}
int f2(int p0, int p1) {
  int v0 = p0;
  int v1 = p1;
  int v2 = (((p0 * 3) * (p0 + p1)) - ((v0 * p1) - v0));
  return p1;
}
int main() {
  int acc = 0;
  acc = acc + f0(2);
  acc = acc + f1(5, 6);
  acc = acc + f2(8, 8);
  print(acc);
  return 0;
}
