int f0(int p0) {
  int v0 = ((p0 - 10) - (p0 + (p0 + p0)));
  int v1 = v0;
  int v2 = (v1 * ((18 * p0) + (v1 * p0)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  if ((p0 + ((7 + 11) * 8)) > 9) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((v2 - 9) + p0) - ((v0 - v1) * v1));
}
int f1(int p0, int p1) {
  int v0 = (p1 - ((p1 + 20) - 5));
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v0 = v0 + k; }
  if ((15 * ((v0 + 8) - p1)) > 9) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0(p1);
  return ((8 * 2) + p0);
}
int f2(int p0) {
  int v0 = (5 - ((p0 + p0) - (p0 * 18)));
  int v1 = ((v0 - v0) + p0);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  int c = f0((7 + p0));
  return (p0 - (v0 - (v0 * 19)));
}
int main() {
  int acc = 0;
  acc = acc + f0(4);
  acc = acc + f1(5, 1);
  acc = acc + f2(1);
  print(acc);
  return 0;
}
