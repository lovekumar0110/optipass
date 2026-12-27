int f0(int p0) {
  int v0 = (((p0 - p0) + (p0 + 18)) + 5);
  int v1 = p0;
  int v2 = ((10 + (4 * v0)) * (7 * (v1 + v0)));
  int k = 0;
  for (k = 0; k < 5; k = k + 1) { v2 = v2 + k; }
  return 16;
}
int f1() {
  int v0 = 3;
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v1 = v1 + k; }
  if ((((4 - v0) + (3 + 12)) - (20 * (v0 * v1))) > 6) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return v1;
}
int main() {
  int acc = 0;
  acc = acc + f0(6);
  acc = acc + f1();
  print(acc);
  return 0;
}
