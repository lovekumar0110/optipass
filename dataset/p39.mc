int f0(int p0) {
  int v0 = p0;
  int v1 = (p0 + 2);
  int k = 0;
  for (k = 0; k < 2; k = k + 1) { v1 = v1 + k; }
  if ((((v0 - 14) - p0) * (v1 * (12 - 9))) > 6) { v1 = v1 - 1; } else { v1 = v1 + 2; }
  return (((v0 * 7) * (12 * 16)) + (13 + (v1 - 17)));
}
int main() {
  int acc = 0;
  acc = acc + f0(9);
  print(acc);
  return 0;
}
