int f0(int p0, int p1) {
  int v0 = ((15 * (p1 - p0)) * ((19 * p0) * p0));
  int v1 = ((p0 * p0) * 13);
  return ((v0 + 12) + (0 + 15));
}
int f1(int p0) {
  int v0 = p0;
  int v1 = (v0 + ((p0 * p0) - (p0 - p0)));
  int v2 = (p0 + 18);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (20 > 9) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0(v1, (v0 * (v2 + (v0 - v0))));
  return c;
}
int main() {
  int acc = 0;
  acc = acc + f0(3, 3);
  acc = acc + f1(2);
  print(acc);
  return 0;
}
