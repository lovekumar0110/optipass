int f0(int p0, int p1) {
  int v0 = (((p0 * p0) - (19 + p0)) + ((p0 - 20) - p0));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  if ((3 - 8) > 0) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 13;
}
int main() {
  int acc = 0;
  acc = acc + f0(2, 3);
  print(acc);
  return 0;
}
