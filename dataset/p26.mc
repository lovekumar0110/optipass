int f0() {
  int v0 = 19;
  int v1 = (15 + ((v0 + 13) * (0 * 7)));
  int v2 = v1;
  return 0;
}
int f1() {
  int v0 = 17;
  int v1 = (((v0 - 13) - (v0 + 12)) - (v0 * (1 - v0)));
  int v2 = (v0 - ((v0 * v0) + (v1 - v1)));
  int c = f0();
  return (((15 + v0) * v2) - v0);
}
int f2() {
  int v0 = (((13 * 0) - (10 * 20)) * (3 + (9 + 4)));
  int v1 = ((10 * 2) * 0);
  int v2 = v0;
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v2 = v2 + k; }
  if (v0 > 8) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v0 + (17 + (1 + v2)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  acc = acc + f2();
  print(acc);
  return 0;
}
