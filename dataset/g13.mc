int f0(int p0) {
  int v0 = (((4 + 5) + 9) + ((0 - 2) - (4 - p0)));
  int v1 = (((v0 - 20) + v0) * ((14 * 17) + v0));
  int v2 = v1;
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v2 = v2 + k; }
  return (((4 + v2) - p0) + 14);
}
int f1(int p0, int p1) {
  int v0 = p1;
  int v1 = ((11 * (v0 * p1)) + (1 - (p0 - v0)));
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v1 = v1 + k; }
  if ((((14 - 16) + v1) - ((15 * p0) + v1)) > 3) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return p1;
}
int main() {
  int acc = 0;
  acc = acc + f0(2);
  acc = acc + f1(4, 6);
  print(acc);
  return 0;
}
