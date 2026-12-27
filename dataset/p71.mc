int f0(int p0, int p1) {
  int v0 = (p0 - p0);
  int v1 = (((14 + p0) + v0) * p1);
  int v2 = (0 + (16 - v0));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (v1 > 7) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((p0 + p1) + (v0 - v2)) * 0);
}
int f1() {
  int v0 = 10;
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0(0, 7);
  acc = acc + f1();
  print(acc);
  return 0;
}
