int f0(int p0) {
  int v0 = (p0 - 18);
  int v1 = v0;
  if ((((2 * v0) * v1) * ((16 + p0) - v0)) > 1) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v1;
}
int f1() {
  int v0 = ((8 + (5 * 11)) + 18);
  int v1 = 0;
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  if ((((v1 * 7) - v0) + (v0 + 18)) > 10) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v1;
}
int f2(int p0, int p1) {
  int v0 = p0;
  int v1 = p0;
  int v2 = p1;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  return 19;
}
int main() {
  int acc = 0;
  acc = acc + f0(6);
  acc = acc + f1();
  acc = acc + f2(4, 0);
  print(acc);
  return 0;
}
