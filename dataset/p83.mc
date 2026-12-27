int f0(int p0) {
  int v0 = p0;
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  if (((p0 - (7 - 1)) + 11) > 6) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return (10 - ((v0 - v0) * (p0 + p0)));
}
int f1(int p0, int p1) {
  int v0 = (((p1 + 8) - p0) * ((p1 - p1) - 20));
  int v1 = (((p0 * v0) - (p0 - v0)) - p1);
  return 18;
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  acc = acc + f1(6, 1);
  print(acc);
  return 0;
}
