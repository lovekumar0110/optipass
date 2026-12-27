int f0(int p0) {
  int v0 = 2;
  int v1 = 16;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  if ((v0 + ((16 - v0) * p0)) > 6) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (10 + ((6 * 19) + (v1 + v1)));
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  print(acc);
  return 0;
}
