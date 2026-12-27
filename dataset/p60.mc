int f0(int p0) {
  int v0 = p0;
  int v1 = (2 * (p0 - (v0 * 4)));
  int v2 = (((3 - v1) + v0) + (6 * (v1 + v0)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  return (p0 + v1);
}
int f1(int p0, int p1) {
  int v0 = 12;
  int v1 = ((14 + (p1 + v0)) + 13);
  int v2 = ((p0 - (18 * 6)) + 15);
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  return p1;
}
int main() {
  int acc = 0;
  acc = acc + f0(0);
  acc = acc + f1(5, 4);
  print(acc);
  return 0;
}
