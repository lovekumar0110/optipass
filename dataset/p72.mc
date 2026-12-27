int f0(int p0, int p1) {
  int v0 = (p1 - ((p1 + p0) * (p0 - p1)));
  int v1 = p0;
  int v2 = ((v0 - (v1 * v1)) * p1);
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v2 = v2 + k; }
  if (4 > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return p0;
}
int main() {
  int acc = 0;
  acc = acc + f0(8, 7);
  print(acc);
  return 0;
}
