int f0() {
  int v0 = ((12 - (13 * 0)) + 15);
  int v1 = (10 * (v0 + v0));
  return (1 + v1);
}
int f1(int p0, int p1) {
  int v0 = (7 * (13 * 7));
  int v1 = ((p1 - (v0 * 19)) + (v0 * p0));
  int v2 = ((v1 - 19) - ((15 * 10) + (v1 * v1)));
  if (11 > 8) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return (((v0 + c) * (v1 * v2)) + (v2 - (v2 + 12)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(1, 0);
  print(acc);
  return 0;
}
