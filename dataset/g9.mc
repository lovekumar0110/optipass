int f0(int p0, int p1) {
  int v0 = p0;
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  return ((13 + p1) * ((v1 * 9) + (13 + 6)));
}
int f1(int p0) {
  int v0 = p0;
  int v1 = (v0 + p0);
  if ((10 + (16 + (p0 - p0))) > 10) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (1 + 4);
}
int main() {
  int acc = 0;
  acc = acc + f0(4, 9);
  acc = acc + f1(0);
  print(acc);
  return 0;
}
