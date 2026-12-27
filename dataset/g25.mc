int f0() {
  int v0 = (15 + ((1 - 18) - 3));
  int k = 0;
  for (k = 0; k < 7; k = k + 1) { v0 = v0 + k; }
  return (((5 * v0) * 20) * v0);
}
int f1(int p0) {
  int v0 = ((p0 * (1 * p0)) - ((19 * 14) + (p0 + 12)));
  if ((11 + (p0 * (p0 - v0))) > 5) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  int c = f0();
  return (((c + 8) - c) * ((c - c) - (c + 1)));
}
int main() {
  int acc = 0;
  acc = acc + f0();
  acc = acc + f1(4);
  print(acc);
  return 0;
}
