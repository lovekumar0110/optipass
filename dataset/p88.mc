int f0() {
  int v0 = (((0 - 14) + 3) * 5);
  int v1 = (v0 + 10);
  int k = 0;
  for (k = 0; k < 3; k = k + 1) { v1 = v1 + k; }
  if (v0 > 3) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (((0 - 16) - (v0 - v0)) - ((4 + v0) - 13));
}
int f1(int p0) {
  int v0 = p0;
  int v1 = (((v0 * v0) - (13 + 11)) + 16);
  int v2 = (((p0 * p0) - (v1 + 13)) - ((v1 * 4) * (9 * 9)));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  if (((1 - 19) + ((v2 + 20) + 10)) > 6) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0();
  return 17;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(5);
  print(acc);
  return 0;
}
