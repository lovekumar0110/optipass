int f0() {
  int v0 = (14 - ((5 + 16) - 7));
  int v1 = ((v0 * v0) - v0);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int f1() {
  int v0 = 4;
  int v1 = 17;
  int v2 = 10;
  if (((v0 - v1) * ((4 - v1) * 3)) > 7) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return (((v2 + 5) + v1) + (v0 * (v2 + c)));
}
int f2(int p0) {
  int v0 = 15;
  int v1 = (v0 * ((v0 - v0) * 17));
  int v2 = (((p0 - p0) - v0) - 16);
  if (14 > 6) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return (v0 * ((0 + 13) + (1 * 3)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  acc = acc + f2(4);
  print(acc);
  return 0;
}
