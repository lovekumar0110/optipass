int f0() {
  int v0 = 10;
  int v1 = 0;
  int v2 = (v1 + v0);
  if ((9 - ((v1 * v2) * 8)) > 6) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (v1 - v1);
}
int f1() {
  int v0 = 14;
  int v1 = v0;
  int k = 0;
  for (k = 0; k < 4; k = k + 1) { v1 = v1 + k; }
  int c = f0();
  return 6;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
