int f0(int p0) {
  int v0 = 3;
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v0 = v0 + k; }
  return p0;
}
int f1(int p0) {
  int v0 = (((p0 + p0) + (p0 + p0)) + ((19 * p0) * (2 + p0)));
  return 17;
}
int main() {
  int acc = 0;
  acc = acc + f0(1);
  acc = acc + f1(5);
  print(acc);
  return 0;
}
