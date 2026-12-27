int f0(int p0, int p1) {
  int v0 = 3;
  return p0;
}
int f1() {
  int v0 = 18;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v0 = v0 + k; }
  if (((v0 - v0) + v0) > 4) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return v0;
}
int f2(int p0) {
  int v0 = 18;
  int v1 = v0;
  int v2 = 10;
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  return 5;
}
int main() {
  int acc = 0;
  acc = acc + f0(2, 6);
  acc = acc + f1();
  acc = acc + f2(1);
  print(acc);
  return 0;
}
