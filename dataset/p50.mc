int f0(int p0) {
  int v0 = (p0 + (p0 - (10 + p0)));
  int v1 = (((p0 * 10) * (p0 - v0)) * (v0 + p0));
  int k = 0;
  for (k = 0; k < 6; k = k + 1) { v1 = v1 + k; }
  return (17 - ((v1 + v1) - v1));
}
int f1() {
  int v0 = 18;
  if ((((5 * v0) - v0) * ((v0 * 16) - (v0 - v0))) > 5) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0(18);
  return c;
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  acc = acc + f1();
  print(acc);
  return 0;
}
