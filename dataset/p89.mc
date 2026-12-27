int f0(int p0, int p1) {
  int v0 = (4 - p1);
  int v1 = 14;
  int v2 = (p0 * 2);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (p1 > 0) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 16;
}
int main() {
  int acc = 0;
  acc = acc + f0(3, 1);
  print(acc);
  return 0;
}
