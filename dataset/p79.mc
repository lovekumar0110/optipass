int f0(int p0) {
  int v0 = (15 + p0);
  int v1 = ((v0 * (v0 - v0)) * ((p0 - p0) + p0));
  if (v1 > 10) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (v0 + ((p0 * 20) + (v1 * v1)));
}
int main() {
  int acc = 0;
  acc = acc + f0(8);
  print(acc);
  return 0;
}
