int f0(int p0, int p1) {
  int v0 = (7 - ((p0 * p0) * (p1 + p0)));
  int v1 = (((7 * 4) - (p0 + p0)) * ((p1 * p0) + p0));
  int v2 = p1;
  if (((v1 - v0) - p0) > 5) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return v2;
}
int main() {
  int acc = 0;
  acc = acc + f0(2, 2);
  print(acc);
  return 0;
}
