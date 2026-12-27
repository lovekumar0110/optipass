int f0() {
  int v0 = (((6 - 20) + (20 + 2)) - ((2 - 0) + 18));
  int v1 = v0;
  int v2 = (v1 - (v1 - (15 * v0)));
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  if (v2 > 3) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (9 + (18 * 20));
}
int f1() {
  int v0 = (((11 + 8) + (9 + 4)) + 16);
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v0 = v0 + k; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
