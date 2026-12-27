int f0(int p0, int p1) {
  int v0 = p1;
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v0 = v0 + k; }
  return p0;
}
int f1(int p0) {
  int v0 = (((p0 - 10) + (15 + 17)) + ((8 * p0) + (13 * p0)));
  if (((p0 + (15 * 17)) + ((v0 + 1) + (v0 * v0))) > 6) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0(p0, 10);
  return (6 * ((19 + v0) + (15 * v0)));
}
int main() {
  int acc = 0;
  acc = acc + f0(7, 7);
  acc = acc + f1(6);
  print(acc);
  return 0;
}
