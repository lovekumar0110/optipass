int f0(int p0, int p1) {
  int v0 = p0;
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v0 = v0 + k; }
  if ((p0 * (p0 * (p1 * 6))) > 0) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (((6 * v0) * p0) + p1);
}
int f1(int p0) {
  int v0 = ((p0 * p0) + p0);
  int v1 = (((1 + p0) + 11) + 20);
  int v2 = (((v1 - 12) + (7 - 13)) - 5);
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  int c = f0((p0 + (v0 + v0)), (p0 + 11));
  return (v0 + p0);
}
int main() {
  int acc = 0;
  acc = acc + f0(3, 2);
  acc = acc + f1(9);
  print(acc);
  return 0;
}
