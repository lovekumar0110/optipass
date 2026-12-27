int f0(int p0) {
  int v0 = p0;
  int v1 = ((0 - p0) * (v0 + (20 + v0)));
  return p0;
}
int f1(int p0) {
  int v0 = (((p0 - 0) * p0) - p0);
  int v1 = ((15 + (p0 - 2)) - ((12 - p0) * (15 * 20)));
  if (17 > 1) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0(((12 + (7 + p0)) * v1));
  return p0;
}
int main() {
  int acc = 0;
  acc = acc + f0(6);
  acc = acc + f1(7);
  print(acc);
  return 0;
}
