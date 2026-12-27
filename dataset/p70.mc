int f0(int p0) {
  int v0 = (4 * (12 + p0));
  int v1 = (3 + p0);
  int v2 = p0;
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v2 = v2 + k; }
  return (7 * ((p0 * 9) + (11 + v0)));
}
int main() {
  int acc = 0;
  acc = acc + f0(9);
  print(acc);
  return 0;
}
