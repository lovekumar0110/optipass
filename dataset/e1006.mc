int f0() {
  int v0 = (18 - ((16 - 20) + (12 + 9)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v0 = v0 + k; }
  return (((v0 + v0) + (v0 - v0)) * (8 * (v0 + v0)));
}
int f1() {
  int v0 = 2;
  int c = f0();
  return ((v0 + c) - (c - (c * v0)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
