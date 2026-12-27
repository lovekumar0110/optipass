int f0(int p0) {
  int v0 = (p0 - 19);
  int v1 = p0;
  int v2 = (p0 + (v0 * (0 + 16)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  return v0;
}
int f1(int p0, int p1) {
  int v0 = (((17 + p0) - (15 - 17)) + (p1 - (12 * p1)));
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  int c = f0(v1);
  return c;
}
int main() {
  int acc = 0;
  acc = acc + f0(1);
  acc = acc + f1(8, 3);
  print(acc);
  return 0;
}
