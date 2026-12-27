int f0(int p0) {
  int v0 = 15;
  int v1 = v0;
  int v2 = ((v0 * (v0 * v0)) - (8 - (v1 + p0)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v2 = v2 + k; }
  if (((0 * v0) - 0) > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v2 - ((p0 - 14) - v1));
}
int main() {
  int acc = 0;
  acc = acc + f0(1);
  print(acc);
  return 0;
}
