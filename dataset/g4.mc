int f0(int p0) {
  int v0 = ((p0 + p0) + (0 * (6 + p0)));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v0 = v0 + k; }
  if (p0 > 7) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return 17;
}
int main() {
  int acc = 0;
  acc = acc + f0(4);
  print(acc);
  return 0;
}
