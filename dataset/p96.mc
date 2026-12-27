int f0(int p0) {
  int v0 = p0;
  int v1 = ((v0 + v0) + (v0 - 11));
  int v2 = (((10 + p0) - (p0 + p0)) * ((18 * v1) + (v1 + v1)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  return ((v0 * (10 + v1)) + v2);
}
int f1() {
  int v0 = 2;
  int v1 = v0;
  return 2;
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1();
  print(acc);
  return 0;
}
