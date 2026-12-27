int f0(int p0, int p1) {
  int v0 = p1;
  int v1 = ((v0 + (18 * 1)) * p0);
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  return p0;
}
int f1(int p0, int p1) {
  int v0 = ((p0 - 6) - ((4 + p1) + p1));
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v0 = v0 + k; }
  if (((p1 + (p0 - v0)) * ((19 * 17) + (p0 + v0))) > 2) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0((((p1 * 13) - (9 + 10)) * p0), (16 + p1));
  return ((2 - c) + (16 + (v0 - p0)));
}
int main() {
  int acc = 0;
  acc = acc + f0(0, 3);
  acc = acc + f1(7, 5);
  print(acc);
  return 0;
}
