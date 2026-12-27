int f0(int p0) {
  int v0 = (p0 * ((p0 + 14) - p0));
  int v1 = p0;
  return v1;
}
int f1(int p0, int p1) {
  int v0 = (((p1 - p0) + (p1 - p1)) + 0);
  int v1 = 18;
  if (13 > 5) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0((p0 - (p1 + v1)));
  return (c + ((v1 + v1) - (c * 4)));
}
int main() {
  int acc = 0;
  acc = acc + f0(9);
  acc = acc + f1(7, 8);
  print(acc);
  return 0;
}
