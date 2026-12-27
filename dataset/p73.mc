int f0() {
  int v0 = (9 * 12);
  int v1 = (v0 - (v0 - (v0 - v0)));
  int v2 = ((11 - (v0 - 1)) + ((v0 * v0) + (v1 * v1)));
  if (((v2 + v1) + 17) > 4) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((v0 * 3) * (v2 + 10)) + v1);
}
int f1() {
  int v0 = (0 * ((12 * 20) * (0 + 4)));
  int v1 = (((12 + 2) + (v0 - v0)) - 15);
  int v2 = 9;
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v2 = v2 + k; }
  int c = f0();
  return v2;
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1();
  print(acc);
  return 0;
}
