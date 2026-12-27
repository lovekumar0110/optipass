int f0(int p0) {
  int v0 = (p0 - ((12 + 5) * (p0 + 18)));
  int v1 = (((18 + p0) * (p0 * p0)) + ((p0 - v0) - v0));
  int v2 = (((p0 - v0) - 8) + (v1 - v0));
  if ((p0 - 18) > 3) { v2 = v2 - 1; } else { v2 = v2 + 2; }
  return (((p0 + 14) * (14 + v2)) + ((7 - p0) + p0));
}
int main() {
  int acc = 0;
  acc = acc + f0(7);
  print(acc);
  return 0;
}
