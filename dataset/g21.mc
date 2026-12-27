int f0(int p0) {
  int v0 = (15 * p0);
  int v1 = 13;
  int v2 = 7;
  return (((v2 + 17) - (11 + p0)) + (v1 - (p0 - 7)));
}
int main() {
  int acc = 0;
  acc = acc + f0(1);
  print(acc);
  return 0;
}
