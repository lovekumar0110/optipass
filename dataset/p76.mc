int f0(int p0) {
  int v0 = p0;
  int v1 = (14 - v0);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  return v1;
}
int f1(int p0) {
  int v0 = p0;
  int v1 = 12;
  int v2 = v1;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  if ((((v0 - v2) - (p0 * 12)) + ((v0 * 19) * (p0 * 19))) > 2) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  int c = f0(4);
  return p0;
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  acc = acc + f1(1);
  print(acc);
  return 0;
}
