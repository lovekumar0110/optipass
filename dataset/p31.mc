int f0(int p0) {
  int v0 = (p0 * 4);
  if (v0 > 8) { v0 = v0 - 1; } else { v0 = v0 + 2; }
  return ((v0 - v0) * (p0 + (p0 + 12)));
}
int main() {
  int acc = 0;
  acc = acc + f0(0);
  print(acc);
  return 0;
}
