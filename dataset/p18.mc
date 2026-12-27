int f0() {
  int v0 = (15 * ((14 - 6) - (3 - 16)));
  int v1 = (((7 + v0) * (15 + 8)) + v0);
  int v2 = (((19 * v0) - (4 - 20)) + 13);
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  if (18 > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (17 - v0);
}
int main() {
  int acc = 0;
  acc = acc + f0();
  print(acc);
  return 0;
}
