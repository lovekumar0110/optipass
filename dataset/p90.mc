int f0(int p0, int p1) {
  int v0 = ((14 * (8 - p0)) * (12 - (p0 + 0)));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  return p1;
}
int main() {
  int acc = 0;
  acc = acc + f0(1, 0);
  print(acc);
  return 0;
}
