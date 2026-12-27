int f0() {
  int v0 = (((20 - 2) + 1) - (17 * (13 * 1)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v0 = v0 + k; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
