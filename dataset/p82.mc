int f0(int p0) {
  int v0 = 5;
  int v1 = ((13 - (v0 * 3)) - v0);
  int v2 = (0 + v1);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v2 = v2 + k; }
  return (8 + v0);
}
int main() {
  int acc = 0;
  acc = acc + f0(4);
  print(acc);
  return 0;
}
