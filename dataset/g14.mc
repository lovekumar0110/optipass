int f0(int p0, int p1) {
  int v0 = ((9 * p1) * (8 + (p1 - 20)));
  int v1 = (8 + v0);
  int v2 = p1;
  if ((((p0 * v0) + (15 * 8)) - ((v0 + p0) - v1)) > 1) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((5 * v0) - (p0 - p1)) - ((p1 - 18) - 13));
}
int main() {
  int acc = 0;
  acc = acc + f0(0, 5);
  print(acc);
  return 0;
}
