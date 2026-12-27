int f0(int p0) {
  int v0 = 6;
  int v1 = (p0 + ((7 + p0) * (v0 * 12)));
  int v2 = 8;
  return (((v2 - v1) - v0) * 13);
}
int f1(int p0, int p1) {
  int v0 = p0;
  int v1 = (v0 - (3 - (p1 - v0)));
  int v2 = (p1 * 6);
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  return 20;
}
int f2(int p0) {
  int v0 = (((p0 * p0) * (p0 + 17)) + ((20 * p0) * 15));
  int v1 = (p0 + (v0 + v0));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v1 = v1 + k; }
  int c = f0((((10 - v0) * v0) * (v0 + p0)));
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1(5, 0);
  acc = acc + f2(9);
  print(acc);
  return 0;
}
