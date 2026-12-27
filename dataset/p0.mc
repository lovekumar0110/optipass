int f0(int p0) {
  int v0 = p0;
  return (6 * p0);
}
int f1(int p0, int p1) {
  int v0 = (((4 - p0) * p1) - 6);
  int v1 = (((v0 + p1) * (0 * p1)) + ((v0 + p0) * (p1 * 15)));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  if (p1 > 9) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0(5);
  acc = acc + f1(9, 3);
  print(acc);
  return 0;
}
