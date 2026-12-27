int f0(int p0) {
  int v0 = (5 + ((10 - 7) - (6 * 18)));
  int v1 = (10 + 7);
  if ((13 - 8) > 9) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return 5;
}
int f1() {
  int v0 = (((5 + 14) + 3) + (1 + 5));
  int v1 = 12;
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int f2(int p0) {
  int v0 = 1;
  int v1 = (v0 * 18);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  if ((6 - ((8 - 17) * 18)) > 0) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0(0);
  acc = acc + f1();
  acc = acc + f2(4);
  print(acc);
  return 0;
}
