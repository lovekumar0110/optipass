int f0(int p0, int p1) {
  int v0 = p0;
  int v1 = v0;
  int v2 = (4 + ((p0 + 10) + p0));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  return 7;
}
int f1(int p0, int p1) {
  int v0 = p1;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v0 = v0 + k; }
  int c = f0((v0 + 3), p1);
  return 10;
}
int main() {
  int acc = 0;
  acc = acc + f0(9, 7);
  acc = acc + f1(4, 8);
  print(acc);
  return 0;
}
