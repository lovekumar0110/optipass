int f0() {
  int v0 = (4 * ((11 - 0) - (6 * 13)));
  int v1 = ((v0 * (13 - 11)) - ((v0 * 9) + (v0 * 15)));
  return (((0 * v1) - v0) + (12 - v0));
}
int f1() {
  int v0 = 10;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  int c = f0();
  return (15 + c);
}
int f2() {
  int v0 = 2;
  int v1 = (((v0 + v0) - (v0 + 8)) - ((v0 * v0) + v0));
  int c = f1();
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  acc = acc + f2();
  print(acc);
  return 0;
}
