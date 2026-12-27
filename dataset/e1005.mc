int f0(int p0) {
  int v0 = (((p0 - p0) - (18 + p0)) - (p0 - 12));
  int v1 = (((1 - 9) - (v0 - v0)) * 0);
  int v2 = v1;
  return 17;
}
int f1(int p0, int p1) {
  int v0 = (p1 + p0);
  int v1 = p0;
  int v2 = (v1 * ((1 - p1) + (p1 * p1)));
  int c = f0((((v0 + v0) + (v2 + 12)) + ((v1 * 10) * (9 * v2))));
  return 19;
}
int main() {
  int acc = 0;
  acc = acc + f0(2);
  acc = acc + f1(2, 1);
  print(acc);
  return 0;
}
