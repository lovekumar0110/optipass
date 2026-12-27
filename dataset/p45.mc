int f0(int p0) {
  int v0 = p0;
  int v1 = v0;
  return (((v0 * v1) - v1) + (v1 - v0));
}
int f1(int p0) {
  int v0 = (((p0 * 15) - (p0 + p0)) - p0);
  int v1 = p0;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  return 20;
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1(4);
  print(acc);
  return 0;
}
