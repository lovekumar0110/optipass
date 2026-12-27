int f0() {
  int v0 = (((6 + 10) * 4) * 16);
  int v1 = v0;
  int v2 = v1;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (1 > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v2 - v2);
}
int f1() {
  int v0 = (((12 - 5) + (5 - 5)) * 14);
  int v1 = 17;
  int v2 = v1;
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  return ((13 * v1) + 7);
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
