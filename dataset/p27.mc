int f0(int p0) {
  int v0 = p0;
  int v1 = 10;
  int v2 = 12;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  if (18 > 10) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return 13;
}
int f1(int p0, int p1) {
  int v0 = ((20 - 10) * ((p0 - 1) * (p0 - p0)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  if ((p1 + p1) > 5) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0((v0 + (15 * p0)));
  return 9;
}
int f2(int p0) {
  int v0 = (p0 * p0);
  int v1 = 17;
  int v2 = ((v0 + 3) + ((p0 + 11) * v0));
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v2 = v2 + k; }
  return (1 + v0);
}
int main() {
  int acc = 0;
  acc = acc + f0(2);
  acc = acc + f1(7, 9);
  acc = acc + f2(7);
  print(acc);
  return 0;
}
