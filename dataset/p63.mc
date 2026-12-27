int f0(int p0) {
  int v0 = (12 * 9);
  int v1 = 19;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  return (v1 + ((5 + 17) - (v1 + p0)));
}
int f1() {
  int v0 = (((0 * 5) * 12) - 1);
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  acc = acc + f1();
  print(acc);
  return 0;
}
