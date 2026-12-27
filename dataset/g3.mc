int f0(int p0, int p1) {
  int v0 = 15;
  int v1 = (p1 - (17 * (4 + 16)));
  int v2 = p0;
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v2 = v2 + k; }
  if (((v1 * (v2 - 4)) - p1) > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((v2 - v2) * (v0 * 0)) - ((v0 * 18) + (v2 - p0)));
}
int main() {
  int acc = 0;
  acc = acc + f0(7, 7);
  print(acc);
  return 0;
}
