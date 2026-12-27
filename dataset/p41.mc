int f0(int p0) {
  int v0 = ((9 * 18) + ((14 + 10) + 18));
  int k = 0;
  for (k = 0; k < 8; k = k + 1) { v0 = v0 + k; }
  return (2 * p0);
}
int f1() {
  int v0 = (((1 - 10) + (19 * 5)) - ((9 - 4) + (13 + 15)));
  if (v0 > 6) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return v0;
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  acc = acc + f1();
  print(acc);
  return 0;
}
