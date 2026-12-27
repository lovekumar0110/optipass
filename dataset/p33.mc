int f0() {
  int v0 = 8;
  int v1 = (((v0 * v0) - (9 - v0)) + ((8 - v0) + (v0 + 2)));
  int v2 = (v0 * v1);
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  if (v2 > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v0 - v1);
}
int f1() {
  int v0 = (19 - ((14 - 15) + 12));
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v0 = v0 + k; }
  if ((20 - ((5 - 15) + (9 - v0))) > 4) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0();
  return 10;
}
int f2(int p0) {
  int v0 = p0;
  if ((((13 - 11) * (p0 + v0)) * p0) > 3) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 0;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  acc = acc + f2(9);
  print(acc);
  return 0;
}
