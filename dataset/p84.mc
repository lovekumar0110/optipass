int f0(int p0) {
  int v0 = (((14 - 11) * 8) * ((19 + p0) + (p0 - p0)));
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v0 = v0 + k; }
  if ((8 + (p0 + (15 + 20))) > 10) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return p0;
}
int f1() {
  int v0 = 11;
  int v1 = (15 - 20);
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v1 = v1 + k; }
  if ((v0 * ((12 - 8) - (8 + v1))) > 9) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  int c = f0(((12 * (10 * v1)) - v1));
  return (v1 + ((v1 + c) + v1));
}
int f2(int p0) {
  int v0 = p0;
  int c = f1();
  return 11;
}
int main() {
  int acc = 0;
  acc = acc + f0(5);
  acc = acc + f1();
  acc = acc + f2(0);
  print(acc);
  return 0;
}
